# RegressionAndOtherStoriesDHMCPlutoSupport.jl

[![CI](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesDHMCPlutoSupport.jl/actions/workflows/CI.yml/badge.svg)](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesDHMCPlutoSupport.jl/actions/workflows/CI.yml)

> **Status:** version 0.2.0, not yet registered. It builds on RegressionAndOtherStories.jl v2, which will be registered first.

The package the RegressionAndOtherStoriesDHMCPluto.jl notebooks load. They work through
*Regression and Other Stories* (ROS) with Pluto, using
[DynamicHMC.jl](https://github.com/tpapp/DynamicHMC.jl) for the models. The models are
translations of the Stan models in
[RegressionAndOtherStoriesCmdStanPluto.jl](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesCmdStanPluto.jl);
Stan (through [CmdStan.jl](https://github.com/StanJulia/CmdStan.jl) v7) remains available to
check a translation against the original: CmdStan.jl is a weak dependency, loaded only
when a notebook compares with Stan (`using CmdStan`).

The datasets and the general functions come from RegressionAndOtherStories.jl (and
through it StatisticalRethinking.jl); this package adds only the DynamicHMC.jl code.

## Installation

Until it is registered, the RegressionAndOtherStoriesDHMCPluto notebooks use a clone in `~/.julia/dev`
next to that project, which finds it there through `[sources]`:

```
$ cd ~/.julia/dev
$ git clone https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesDHMCPlutoSupport.jl.git RegressionAndOtherStoriesDHMCPlutoSupport
```

This package needs Julia 1.11 or later. Running the Stan version of a model also needs
CmdStan.jl in the environment (`using CmdStan`) and a CmdStan installation (≥ 2.40); see the
CmdStan.jl README. The DynamicHMC.jl models need neither.

## Contents

`using RegressionAndOtherStoriesDHMCPlutoSupport` loads:

* [RegressionAndOtherStories.jl](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStories.jl)
  v2: the datasets (`ros_datadir`, `arm_datadir`) and `jitter`, and through it
  [StatisticalRethinking.jl](https://github.com/StatisticalRethinkingJulia/StatisticalRethinking.jl)
  v6 with the general functions: `model_summary`, `summary_value`, `hpdi`, `PI`, `link`,
  `lppd`, `psisloo`, `waic`, `pk_qualify`, `compare_models`, `compare_posteriors`,
  `notebook_layout`, `default_figure_resolution`, the Stan-style log mass functions
  (`binomial_logit_lpmf`, `poisson_log_lpmf`, `categorical_logit_lpmf`,
  `neg_binomial_2_log_lpmf`, `ordered_logistic_lpmf`), `logistic`, `log1pexp`, …, and,
  through package extensions, the plotting functions (with Makie) and the methods for
  CmdStan.jl results (with CmdStan).
* DynamicHMC.jl, TransformVariables.jl, LogDensityProblems.jl and TransformedLogDensities.jl, re-exported, and the packages the notebooks used through earlier versions (CategoricalArrays, Dates, DataStructures, NamedTupleTools, OrderedCollections, DelimitedFiles, Unicode).
* The DynamicHMC.jl code of this package:

  | Function | Does | Stan counterpart |
  |---|---|---|
  | `dhmc_sample(model, t; ndraws, nchains, rng, warmup_stages, init, ad)` | NUTS on a callable model with TransformVariables.jl transformation `t`, several chains; `ad = :ReverseDiff` (compiled tape) for models with hundreds of parameters | `stan(m, Sample(); data, init)` |
  | `dhmc_quap(model, t; init)` | quadratic approximation: posterior mode and covariance; `distr(q)`, `posterior_df(q; draws)` | `stan_glm(..., algorithm = "optimizing")`, CmdStan's `laplace` |
  | `posterior_df(r)` | draws as a DataFrame with Stan-style column names (`mu`, `b.1`, `S.1.2`) | `posterior_df(fit)` |
  | `dhmc_summary(r)`, `dhmc_summary(post)` | mean, sd, bulk ESS and R̂ per parameter element, of a result or a table of draws | `fit_summary(fit)` |
  | `tree_summary(r)` | acceptance rate, tree depth, divergences | CmdStan's diagnostics |
  | `compare_with_stan(name, prog, data, post; method, params, kwargs...)` | (needs `using CmdStan`) compiles and runs the Stan program, compares with `post`; also returns the elapsed times (`dhmc_s`, `stan_s`, `stan_chains_s`, `stan_compile_s`) | |
  | `dhmc_elapsed(r)`, `dhmc_elapsed(post)` | elapsed time of a DynamicHMC run (kept as metadata of `posterior_df(r)`) | |

  Without CmdStan.jl, calling `compare_with_stan` gives a `MethodError` that says to load it.

## Usage

A model is a callable struct holding the data, which returns the log density for a
NamedTuple of parameters; a TransformVariables.jl transformation takes the place of
Stan's constraints. The election regression of ROS chapter 7:

```julia
using CairoMakie
using RegressionAndOtherStoriesDHMCPlutoSupport     # also loads DynamicHMC.jl

hibbs = CSV.read(ros_datadir("ElectionsEconomy", "hibbs.csv"), DataFrame)

struct M7_1
    growth::Vector{Float64}
    vote::Vector{Float64}
end
(m::M7_1)(θ) = logpdf(Normal(50, 10), θ.a) + logpdf(Normal(5, 5), θ.b) +
    logpdf(Exponential(5), θ.sigma) +
    loglikelihood(MvNormal(θ.a .+ θ.b .* m.growth, θ.sigma), m.vote)

r = dhmc_sample(M7_1(hibbs.growth, hibbs.vote), as((a = asℝ, b = asℝ, sigma = asℝ₊)))
dhmc_summary(r)

post = posterior_df(r)
hpdi(post.b)
trankplot(post, "b")
```

The same model with Stan, to check the translation:

```julia
using CmdStan

m7_1 = StanModel("m7_1", "
data { int N; vector[N] growth; vector[N] vote; }
parameters { real a; real b; real<lower=0> sigma; }
model {
    a ~ normal(50, 10);
    b ~ normal(5, 5);
    sigma ~ exponential(0.2);
    vote ~ normal(a + b * growth, sigma);
}")

fit = stan(m7_1, Sample(); data = (N = nrow(hibbs), growth = hibbs.growth, vote = hibbs.vote))
compare_posteriors(post, posterior_df(fit))
```

A DAG:

```julia
using CausalInference

dag_6_1 = DAG("dag{ U [unobserved]; X -> Y; X <- U <- A -> C -> Y; U -> B <- C }")
adjustment_sets(dag_6_1, :X, :Y)      # [[:A], [:C]]
```

## Issues, comments and questions

Please file issues, comments and questions
[here](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesDHMCPlutoSupport.jl/issues).
Pull requests are also welcome.
