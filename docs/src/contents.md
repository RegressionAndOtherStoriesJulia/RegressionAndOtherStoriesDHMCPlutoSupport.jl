# Contents

`using RegressionAndOtherStoriesDHMCPlutoSupport` loads:

* [RegressionAndOtherStories.jl](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStories.jl)
  v2 (see its [Functions](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStories.jl/dev/functions/) page): the datasets (`ros_datadir`, `arm_datadir`), `jitter` and the general functions:
  `model_summary`, `summary_value`, `link`, `lppd`, `psisloo`, `waic`, `pk_qualify`,
  `compare_posteriors`, `getellipsepoints`,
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
