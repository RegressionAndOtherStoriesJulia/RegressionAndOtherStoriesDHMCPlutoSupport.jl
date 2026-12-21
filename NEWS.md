# RegressionAndOtherStoriesDHMCPlutoSupport.jl: versions

## Version 0.1.2

1. Compat: Optim 1.13.3 or later. Optim 1.12.0 and 1.13.0–1.13.2 fail in `dhmc_quap` with the current LineSearches and NLSolversBase.
2. CI: a Downgrade workflow tests with the lowest compatible versions.

## Version 0.1.1

1. Documentation: a [docs site](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStoriesDHMCPlutoSupport.jl/stable/) with the contents, an example and the functions; the README is a summary.
2. The `compare_with_stan` docstring links to `compare_posteriors` in the RegressionAndOtherStories.jl documentation. The code is unchanged.

## Version 0.1.0

1. First registered version. The package the RegressionAndOtherStoriesDHMCPluto notebooks load: the DynamicHMC.jl code
   for the translated models, `compare_with_stan` (with CmdStan.jl loaded) and the
   re-exported RegressionAndOtherStories.jl v2, which holds the datasets and the
   general functions.
