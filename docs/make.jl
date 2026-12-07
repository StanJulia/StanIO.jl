# see documentation at https://documenter.juliadocs.org/stable/

using Documenter, StanIO

makedocs(
    modules = [StanIO],
    format = Documenter.HTML(; prettyurls = get(ENV, "CI", nothing) == "true"),
    authors = "Rob J Goedman",
    sitename = "StanIO.jl",
    pages = Any["Home" => "index.md"],
)

# Deploys to the gh-pages branch with the workflow's GITHUB_TOKEN.
deploydocs(
    repo = "github.com/StanJulia/StanIO.jl.git",
    devbranch = "main",
    push_preview = true,
)
