"""
    RegressionAndOtherStoriesDHMCPlutoSupport

Support functions and datasets for the RegressionAndOtherStoriesDHMCPluto notebooks
(Regression and Other Stories, with the models of the
RegressionAndOtherStoriesCmdStanPluto notebooks translated to DynamicHMC.jl).

The datasets are those of RegressionAndOtherStoriesCmdStanPlutoSupport (`ros_datadir`,
`arm_datadir`). The functions were taken from StatisticalRethinkingDHMCPlutoSupport,
so the notebooks only need this one package. It re-exports DynamicHMC.jl,
TransformVariables.jl and the LogDensityProblems packages a translated model needs,
and adds `dhmc_sample`, `posterior_df`, `dhmc_summary`, `tree_summary`,
`pointwise_loglik`, `dhmc_quap` (the quadratic approximation, as rstanarm's
`algorithm = "optimizing"`) and Stan-style log probability functions
(`binomial_logit_lpmf`, …) on top of them.

It also has the shared notebook code (`notebook_layout`). Functions that need
other packages live in package extensions and become available once that
package is loaded: running the Stan version of a model next to its translation
(`compare_with_stan`, `fit_summary`, and `posterior_df`, `distr` and `loglik` of
CmdStan.jl results) needs `using CmdStan`; plotting needs Makie/CairoMakie and
the causal-graph functions need CausalInference or GraphViz.
"""
module RegressionAndOtherStoriesDHMCPlutoSupport

using Reexport

@reexport using CSV, DataFrames, Distributions, CategoricalArrays
@reexport using DelimitedFiles, Unicode, OrderedCollections, DataStructures, NamedTupleTools, Dates
@reexport using StatsBase, Statistics, Random, LinearAlgebra
@reexport using NamedArrays, KernelDensity, LaTeXStrings, Graphs
@reexport using DynamicHMC, LogDensityProblems, TransformVariables, TransformedLogDensities

using PSIS: PSIS
using StatsFuns: logistic, logsumexp, log1pexp, softmax, logaddexp, log1mexp
using SpecialFunctions: loggamma, logabsbinomial
using LogDensityProblemsAD: ADgradient
using MCMCDiagnosticTools: ess_rhat
import ForwardDiff
import ReverseDiff
import Optim
using DocStringExtensions: SIGNATURES

"""
Default figure size used by the plotting functions and the notebooks.
"""
default_figure_resolution = (1100, 600)

"""
    ros_datadir(parts...)

Path to a ROS dataset in this package: `ros_datadir("HDI", "hdi.csv")` is
`data/ROS/HDI/hdi.csv`. Without arguments, the path to `data/ROS`.

### Example
```julia
hibbs = CSV.read(ros_datadir("ElectionsEconomy", "hibbs.csv"), DataFrame)
```
"""
ros_datadir(parts...) = normpath(joinpath(@__DIR__, "..", "data", "ROS", parts...))

"""
    arm_datadir(parts...)

Path to an ARM dataset in this package: `arm_datadir("radon", "radon.csv")` is
`data/ARM/radon/radon.csv`. Without arguments, the path to `data/ARM`.
"""
arm_datadir(parts...) = normpath(joinpath(@__DIR__, "..", "data", "ARM", parts...))

"""
    ros_path(dataset = missing; env_var = "JULIA_ROS_HOME")

Path to a dataset folder in a copy of the R package ROS-Examples, which
`ENV[env_var]` points to; "" (with a warning) if it is not set.
"""
function ros_path(dataset::Union{AbstractString, Missing} = missing; env_var = "JULIA_ROS_HOME")
    haskey(ENV, env_var) || (@warn "$env_var environment variable not defined."; return "")
    ismissing(dataset) ? normpath(ENV[env_var]) : normpath(joinpath(ENV[env_var], dataset))
end

"""
    ros_data(dataset, parts...; env_var = "JULIA_ROS_HOME")

Path to a file in the `data` folder of a dataset in a copy of ROS-Examples:
`ros_data("HDI", "hdi.dat")`. "" (with a warning) if `ENV[env_var]` is not set.
"""
function ros_data(dataset, parts...; env_var = "JULIA_ROS_HOME")
    haskey(ENV, env_var) || (@warn "$env_var environment variable not defined."; return "")
    normpath(joinpath(ros_path(dataset; env_var), "data", parts...))
end

# General helpers
include("general/hpdi.jl")
include("general/PI.jl")
include("general/link.jl")
include("general/lin.jl")
include("general/estimparam.jl")
include("general/meanlowerupper.jl")
include("general/simulate.jl")
include("general/logprob.jl")
include("general/model_summary.jl")
include("general/scale.jl")

# Model comparison: lppd, PSIS and WAIC
include("comparison/lppd.jl")
include("comparison/psis.jl")
include("comparison/sample_dataframe.jl")

# Shared notebook code
include("general/summary_value.jl")
include("general/jitter.jl")
include("general/zscore_transform.jl")
include("general/errorbars.jl")
include("general/nested_columns.jl")
include("comparison/compare_models.jl")
include("notebook/layout.jl")

# Translated models: sampling with DynamicHMC.jl and its results
include("dhmc/sampling.jl")
include("dhmc/results.jl")
include("dhmc/compare.jl")
include("dhmc/lpmf.jl")
include("dhmc/ordered.jl")
include("dhmc/quap.jl")
include("dhmc/regression.jl")

# Internal utilities for the plotting extensions
include("utilities/bin_vector.jl")
include("utilities/rank_vector.jl")

# Function stubs and types filled in by the package extensions
include("plotting/stubs.jl")
include("causal/dag_types.jl")
include("causal/dag.jl")
include("causal/stubs.jl")
include("stan/stubs.jl")

function __init__()
    Base.Experimental.register_error_hint(cmdstan_error_hint, MethodError)
end

export
    default_figure_resolution,
    ros_datadir,
    arm_datadir,
    ros_path,
    ros_data,
    logistic,
    logsumexp,
    log1pexp,
    softmax,
    logaddexp,
    log1mexp,
    posterior_df,
    fit_summary,
    summary_value,
    distr,
    notebook_layout,
    DHMCResult,
    dhmc_sample,
    draws_array,
    DHMCQuap,
    dhmc_quap,
    quap_summary,
    Regression,
    transformation,
    dhmc_summary,
    tree_summary,
    compare_posteriors,
    compare_with_stan,
    dhmc_elapsed,
    pointwise_loglik,
    binomial_logit_lpmf,
    poisson_log_lpmf,
    categorical_logit_lpmf,
    neg_binomial_2_log_lpmf,
    ordered_logistic_lpmf,
    OrderedVector

end # module
