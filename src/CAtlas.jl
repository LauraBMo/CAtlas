"""
    CAtlas

The family database of the Casas–Alvero project, and the tooling that keeps it honest.

This package is the database's engine: a strict markdown front-matter parser, a validator with
stable error codes, a typed relation graph, and exporters (JSON, DOT/Mermaid, HTML browser,
figures). The content lives in `db/` — one markdown card per family, result, method, reference,
question or plan — and the proof code lives in `checks/`.

Typical use is through the command line:

```julia
using CAtlas
exit(CAtlas.main(["check"]))
```

or `bin/catlas check` from a shell, which does the same thing.

See `README.md` for how to read the database and `CONTRIBUTING.md` for how to add to it.
"""
module CAtlas

using Dates
using SHA

include("frontmatter.jl")
include("card.jl")
include("db.jl")
include("graph.jl")
include("check.jl")
include("index.jl")
include("render.jl")
include("visuals.jl")
include("cli.jl")

export Card, Db, load_db, check_db, build_graph, build_index, main

end # module
