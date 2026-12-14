# RegressionAndOtherStoriesDHMCPlutoSupport.jl

[![CI](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesDHMCPlutoSupport.jl/actions/workflows/CI.yml/badge.svg)](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesDHMCPlutoSupport.jl/actions/workflows/CI.yml)

> **Status:** new, not yet registered. The RegressionAndOtherStoriesDHMCPluto notebooks that will use it are still being written.

Support functions and datasets for the
RegressionAndOtherStoriesDHMCPluto.jl notebooks,
which work through *Regression and Other Stories* (ROS) with Pluto, using
[DynamicHMC.jl](https://github.com/tpapp/DynamicHMC.jl) for the models. The models are
translations of the Stan models in
[RegressionAndOtherStoriesCmdStanPluto.jl](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesCmdStanPluto.jl);
Stan (through [CmdStan.jl](https://github.com/StanJulia/CmdStan.jl) v7) remains available to
check a translation against the original: CmdStan.jl is a weak dependency, loaded only
when a notebook compares with Stan (`using CmdStan`).

The datasets are those of
[RegressionAndOtherStoriesCmdStanPlutoSupport.jl](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesCmdStanPlutoSupport.jl),
whose `scripts` show how they were made from ROS-Examples. The functions are those of
[StatisticalRethinkingDHMCPlutoSupport.jl](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingDHMCPlutoSupport.jl),
without its Statistical Rethinking chapter helpers.
Collecting only what the notebooks use in one package keeps their dependency tree small.

## Installation

The package is not registered yet. The RegressionAndOtherStoriesDHMCPluto notebooks use a
clone in `~/.julia/dev` next to that project, which finds it there through `[sources]`:

```
$ cd ~/.julia/dev
$ git clone https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesDHMCPlutoSupport.jl.git RegressionAndOtherStoriesDHMCPlutoSupport
```

This package needs Julia 1.11 or later. Running the Stan version of a model also needs
CmdStan.jl in the active environment, `using CmdStan`, and a CmdStan installation (≥ 2.40);
see the CmdStan.jl README. The DynamicHMC.jl models need neither.

## Contents

Always available after `using RegressionAndOtherStoriesDHMCPlutoSupport`:

* Data: `ros_datadir` (`ros_datadir("ElectionsEconomy", "hibbs.csv")` is `data/ROS/ElectionsEconomy/hibbs.csv`) and
  `arm_datadir` for the ARM datasets; `ros_path` and `ros_data` for the original files in a copy of
  ROS-Examples (`ENV["JULIA_ROS_HOME"]`).
* Summaries and intervals: `model_summary`, `hpdi`, `PI`, `estimparam`, `meanlowerupper`.
* Posterior helpers: `link`, `lin`, `simulate`, `logprob`, `lppd`, `psisloo`, `pk_qualify`, `waic`, `var2`, `scale!` / `scale_df_cols!`.
* `logistic` (from StatsFuns) and `default_figure_resolution`.
* `DAG("X -> Y; X <- U -> Y; U [unobserved]")`: a DAG written as for R's `dagitty`, without data. See the CausalInference functions below.
* DAG types returned by the CausalInference extension: `AbstractDAG`, `PCDAG`, `FCIDAG`, `GESDAG`.
* Translated models, on top of DynamicHMC.jl:

  | Function | Does | Stan counterpart |
  |---|---|---|
  | `dhmc_sample(model, t; ndraws, nchains, rng, warmup_stages, init, ad)` | NUTS on a callable model with TransformVariables.jl transformation `t`, several chains; `ad = :ReverseDiff` (compiled tape) for models with hundreds of parameters | `stan(m, Sample(); data, init)` |
  | `dhmc_quap(model, t; init)` | quadratic approximation: posterior mode and covariance; `distr(q)`, `posterior_df(q; draws)`, `quap_summary(q)` | `stan_glm(..., algorithm = "optimizing")`, CmdStan's `laplace` |
  | `Regression(y, (b1 = x1, …), a_sd, b_sd)`, `transformation(m)` | a Gaussian linear regression model and its transformation; the priors can also be given as `Normal` distributions | `stan_glm` with a Gaussian family |
  | `posterior_df(r)` | draws as a DataFrame with Stan-style column names (`mu`, `b.1`, `S.1.2`) | `posterior_df(fit)` |
  | `draws_array(r)` | draws × chains × parameter elements, e.g. for MCMCChains | |
  | `dhmc_summary(r)` | mean, sd, bulk ESS and R̂ per parameter element | `fit_summary(fit)` |
  | `dhmc_summary(post)` | the same for a table of draws, including columns computed from them | |
  | `tree_summary(r)` | acceptance rate, tree depth, divergences | CmdStan's diagnostics |
  | `pointwise_loglik(f, r)`, `pointwise_loglik(f, q; draws, rng)` | draws × observations log likelihood, of a NUTS result `r` or of draws from a quadratic approximation `q`, for `compare_models`, `psisloo`, `waic` | `log_lik` in `generated quantities` |
  | `binomial_logit_lpmf`, `poisson_log_lpmf`, `categorical_logit_lpmf`, `neg_binomial_2_log_lpmf`, `ordered_logistic_lpmf` | numerically stable log probabilities on the scale of the linear predictor | the Stan functions of the same name |
  | `OrderedVector(n)` | TransformVariables transformation to an increasing vector | Stan's `ordered[n]` |
  | `compare_posteriors(post, post_stan)` | means and sds of two posteriors side by side | |
  | `compare_with_stan(name, prog, data, post; method, params, kwargs...)` | (needs `using CmdStan`) compiles and runs the Stan program, compares with `post`; also returns the elapsed times (`dhmc_s`, `stan_s`, `stan_chains_s`, `stan_compile_s`) | |
  | `dhmc_elapsed(r)`, `dhmc_elapsed(post)` | elapsed time of a DynamicHMC run (kept as metadata of `posterior_df(r)`) | |

  Also exported: `logsumexp`, `log1pexp` and `softmax` (from StatsFuns).

* Shared notebook code:

  | Function | Does | Replaces (StanSample.jl) |
  |---|---|---|
  | `summary_value(ms, :a, :mean)` | one statistic for one parameter from a `fit_summary`/`model_summary` table | `ms[:a, :mean]` |
  | `notebook_layout(; left, right)` | the page-width `<style>` cell | the `html"<style>…"` cell |

* With CmdStan.jl loaded (`using CmdStan`, the CmdStan extension):

  | Function | Does | Replaces (StanSample.jl) |
  |---|---|---|
  | `posterior_df(fit)` | draws as a DataFrame, one column per variable element, no `chain`/`draw`/`__` columns | `read_samples(m, :dataframe)` |
  | `posterior_df(q)` | the draws of a `quap` result | `sample(qm)` |
  | `fit_summary(fit, [:a, :b])` | `stansummary` rows for those variables (`:b` selects `b[1]`, `b[2]`, …) | `describe(m, [:a, :b])` |
  | `distr(q)` | `Normal` (one parameter) or `MvNormal` from a `quap` result | `qm.distr` |
  | `loglik(fit)` | the pointwise log likelihood from the `log_lik` columns, for `compare_models` | |

  Without CmdStan.jl, calling `compare_with_stan` or `fit_summary` gives a `MethodError`
  that says to load it.

* Re-exported: DynamicHMC.jl, TransformVariables.jl, LogDensityProblems.jl,
  TransformedLogDensities.jl, CSV, DataFrames, Distributions, StatsBase, Statistics, Random, LinearAlgebra,
  NamedArrays, KernelDensity, LaTeXStrings and Graphs.

Through package extensions, once the other packages are loaded:

| Load | Adds |
|---|---|
| Makie (or CairoMakie) | `trankplot`, `plot_chains`, `pairplot`, `plot_model_coef`, `getellipsepoints` |
| Makie and CmdStan | `plot_model_coef([fit1, fit2], [:a, :b])` for a vector of `StanResult`s |
| CausalInference | `adjustment_sets`, `implied_independencies`, `equivalent_dags` and `instrumental_variables`, as in R's `dagitty` |
| CausalInference | `create_pcalg_gauss_dag`, `create_pcalg_cmi_dag`, `create_fci_dag`, `create_ges_dag`, `all_paths`, `skeleton_graph`, `to_gv`, and `dsep` / `backdoor_criterion` / `is_collider` / `list_backdoor_adjustment` methods for the DAG types |
| GraphViz and CairoMakie | `gvplot`, `create_png_image` |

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
