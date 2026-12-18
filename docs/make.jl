using RegressionAndOtherStoriesDHMCPlutoSupport, Documenter

# CmdStan.jl activates the CmdStan extension (compare_with_stan's method).
using CmdStan

makedocs(
    sitename = "RegressionAndOtherStoriesDHMCPlutoSupport.jl",
    authors = "Rob Goedman and contributors.",
    modules = [RegressionAndOtherStoriesDHMCPlutoSupport, Base.get_extension(RegressionAndOtherStoriesDHMCPlutoSupport, :CmdStanExt)],
    checkdocs = :exports,
    repo = Remotes.GitHub("RegressionAndOtherStoriesJulia", "RegressionAndOtherStoriesDHMCPlutoSupport.jl"),
    format = Documenter.HTML(prettyurls = haskey(ENV, "GITHUB_ACTIONS"), edit_link = "main"),
    pages = ["Home" => "index.md", "Contents" => "contents.md", "Example" => "example.md",
        "Functions" => "functions.md"],
)

deploydocs(
    repo = "github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesDHMCPlutoSupport.jl.git",
    devbranch = "main",
    push_preview = true,
)
