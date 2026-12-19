# RegressionAndOtherStoriesDHMCPlutoSupport.jl

[![CI](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesDHMCPlutoSupport.jl/actions/workflows/CI.yml/badge.svg)](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesDHMCPlutoSupport.jl/actions/workflows/CI.yml)
[![Docs](https://img.shields.io/badge/docs-dev-blue.svg)](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStoriesDHMCPlutoSupport.jl/dev/)
[![Coverage](https://codecov.io/gh/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesDHMCPlutoSupport.jl/branch/main/graph/badge.svg)](https://codecov.io/gh/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesDHMCPlutoSupport.jl)

The support package of the [RegressionAndOtherStoriesDHMCPluto.jl](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesDHMCPluto.jl) notebooks, which work through *Regression and Other Stories* (ROS) with [DynamicHMC.jl](https://github.com/tpapp/DynamicHMC.jl) and [Pluto](https://plutojl.org). Their models are translations of the Stan models in [RegressionAndOtherStoriesCmdStanPluto.jl](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesCmdStanPluto.jl). It re-exports [RegressionAndOtherStories.jl](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStories.jl) v2, the shared base of the three notebook projects (the datasets via `ros_datadir` and `arm_datadir`, summaries, model comparison and the plotting extension), and adds only the DynamicHMC.jl code.

## Usage

To work through the book, you don't install this package yourself: use the [RegressionAndOtherStoriesDHMCPluto.jl](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesDHMCPluto.jl) notebooks. Their project depends on this package, so installing the notebook project (`Pkg.instantiate()`) installs it, together with RegressionAndOtherStories.jl, and each notebook loads it with one `using` line. [Running the notebooks](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStories.jl/dev/#Running-the-notebooks) shows the steps.

The [RegressionAndOtherStories.jl documentation](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStories.jl/dev/) describes the three notebook projects and how the packages fit together.

## Installation (for updates or maintenance)

Add the package yourself only to work on it, or to use its functions outside the notebooks:

```julia
julia> using Pkg
julia> Pkg.add("RegressionAndOtherStoriesDHMCPlutoSupport")
```

Julia 1.11 or later. The DynamicHMC.jl models need nothing else. Only `compare_with_stan`, which runs the Stan version of a model to check a translation, needs CmdStan.jl (`using CmdStan`, a weak dependency that activates this package's CmdStan extension) and a CmdStan installation (≥ 2.40).

## Documentation

The [documentation](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStoriesDHMCPlutoSupport.jl/dev/) has:

* [Contents](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStoriesDHMCPlutoSupport.jl/dev/contents/): the DynamicHMC.jl functions and their Stan counterparts;
* [Example](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStoriesDHMCPlutoSupport.jl/dev/example/): the election regression of ROS chapter 7 with DynamicHMC.jl, and the same model with Stan;
* [Functions](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStoriesDHMCPlutoSupport.jl/dev/functions/): the reference of the package's functions.

## Versions

### Version 0.1.1

1. Documentation: a [docs site](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStoriesDHMCPlutoSupport.jl/stable/) with the contents, an example and the functions; the README is a summary.
2. The `compare_with_stan` docstring links to `compare_posteriors` in the RegressionAndOtherStories.jl documentation. The code is unchanged.

### Version 0.1.0

1. First registered version. The package the RegressionAndOtherStoriesDHMCPluto notebooks load: the DynamicHMC.jl code
   for the translated models, `compare_with_stan` (with CmdStan.jl loaded) and the
   re-exported RegressionAndOtherStories.jl v2, which holds the datasets and the
   general functions.

## License

The code in this package is released under the [MIT License](LICENSE.md). The datasets come with RegressionAndOtherStories.jl and remain under the terms of their original sources.

## Questions and issues

Please open an [issue](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesDHMCPlutoSupport.jl/issues) for problems or questions. Pull requests are welcome.
