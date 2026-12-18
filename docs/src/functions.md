```@meta
CurrentModule = RegressionAndOtherStoriesDHMCPlutoSupport
```

# Functions

The functions this package adds; everything RegressionAndOtherStories.jl exports is documented on its
[Functions](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStories.jl/dev/functions/) page.

```@docs
RegressionAndOtherStoriesDHMCPlutoSupport
```

## Sampling and quadratic approximation

```@docs
dhmc_sample
dhmc_quap
DHMCResult
DHMCQuap
```

## Results

```@docs
posterior_df(::DHMCResult)
posterior_df(::DHMCQuap)
distr(::DHMCQuap)
dhmc_summary
tree_summary
dhmc_elapsed
```

## Comparing with Stan

```@docs
compare_with_stan
```
