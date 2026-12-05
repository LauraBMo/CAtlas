using CAtlas
using Documenter

DocMeta.setdocmeta!(CAtlas, :DocTestSetup, :(using CAtlas); recursive=true)

makedocs(;
    modules=[CAtlas],
    authors="Laura Brustenga i Moncusí <brust@math.ku.dk> and contributors",
    repo="https://github.com/LauraBMo/CAtlas/blob/{commit}{path}#{line}",
    sitename="CAtlas",
    format=Documenter.HTML(;
        prettyurls=get(ENV, "CI", "false") == "true",
        canonical="https://LauraBMo.github.io/CAtlas",
        edit_link="main",
        assets=String[],
    ),
    pages=[
        "Home" => "index.md",
    ],
)

deploydocs(;
    repo="github.com/LauraBMo/CAtlas",
    devbranch="main",
)
