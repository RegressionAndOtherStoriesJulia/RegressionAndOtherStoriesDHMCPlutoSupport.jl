"""
    RegressionAndOtherStoriesDHMCPlutoSupport

The package the RegressionAndOtherStoriesDHMCPluto notebooks load (Regression
and Other Stories, with the models of the RegressionAndOtherStoriesCmdStanPluto
notebooks translated to DynamicHMC.jl).

It re-exports RegressionAndOtherStories.jl (the datasets and the functions the
three notebook projects share), DynamicHMC.jl, TransformVariables.jl and the
LogDensityProblems packages a translated model needs, and adds the DynamicHMC
code: `dhmc_sample`, `posterior_df` of its results, `dhmc_summary`,
`tree_summary` and `dhmc_quap` (the quadratic approximation, as rstanarm's
`algorithm = "optimizing"`).

Running the Stan version of a model next to its translation (`compare_with_stan`)
needs `using CmdStan`.
"""
module RegressionAndOtherStoriesDHMCPlutoSupport

using Reexport

@reexport using RegressionAndOtherStories
@reexport using DynamicHMC, LogDensityProblems, TransformVariables, TransformedLogDensities
# Packages the notebooks have used from earlier versions of this package
@reexport using CategoricalArrays, DelimitedFiles, Unicode, OrderedCollections
@reexport using DataStructures, NamedTupleTools, Dates

import RegressionAndOtherStories: posterior_df, distr
using LogDensityProblemsAD: ADgradient
using MCMCDiagnosticTools: ess_rhat
import ForwardDiff
import ReverseDiff
import Optim

# Translated models: sampling with DynamicHMC.jl and its results
include("dhmc/sampling.jl")
include("dhmc/results.jl")
include("dhmc/quap.jl")

# compare_with_stan, implemented in the CmdStan extension
include("stan/stubs.jl")

function __init__()
    Base.Experimental.register_error_hint(cmdstan_error_hint, MethodError)
end

export
    DHMCResult,
    dhmc_sample,
    DHMCQuap,
    dhmc_quap,
    dhmc_summary,
    tree_summary,
    compare_with_stan,
    dhmc_elapsed

end # module
