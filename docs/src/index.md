# RegressionAndOtherStoriesDHMCPlutoSupport.jl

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

* [Contents](@ref): what the package exports, next to its Stan counterparts;
* [Example](@ref): the election regression of ROS chapter 7 with DynamicHMC.jl, and the same model with Stan;
* [Functions](@ref): the docstrings of the package's own functions.

## License

The code in this package is released under the [MIT License](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesDHMCPlutoSupport.jl/blob/main/LICENSE.md). The datasets come with RegressionAndOtherStories.jl and remain under the terms of their original sources.
