# Figures for the README and for anyone browsing the repo.
#
# Everything is DOT text built from the card set, rendered with graphviz when it is
# installed. No other dependency: if `dot` is missing the .dot sources are still
# written, so the figures can be rendered anywhere.

_dotq(s::AbstractString) = replace(s, "\\" => "\\\\", "\"" => "\\\"", "\n" => "\\n")
# DOT line breaks must survive escaping: escape each part, then join with the two
# characters \ and n.
_lab(parts::AbstractString...) = join(_dotq.(parts), "\\n")

const STATUS_FILL = Dict(
    "excluded" => "#e8f5ec", "proved" => "#e8f5ec", "closed" => "#eef2f5",
    "partial" => "#fff6e0", "open" => "#fdeceb", "near-miss" => "#f3ecff",
    "counterexample" => "#ffd9d6", "survey" => "#f6f8fa",
)

function _node(c::Card)
    fill = get(STATUS_FILL, c.status, "#ffffff")
    lab = _lab(split(c.id, '/'; limit = 2)[2], "[" * c.status * "]")
    return "  \"$(_dotq(c.id))\" [label=\"$lab\" fillcolor=\"$fill\" color=\"$(KIND_COLOUR[c.kind])\" fontcolor=\"#1f2328\"];\n"
end

"""Group `c` under the first stratum ancestor, else its own mini-root."""
function _cluster_key(d::Db, c::Card)
    cur = c; seen = Set{String}()
    while true
        parents = [t for (r, t, _) in cur.rel if r == "part_of" && haskey(d.byid, t)]
        isempty(parents) && return "root:" * cur.id
        p = d.byid[parents[1]]
        p.kind == "stratum" && return p.id
        cur.id in seen && return "root:" * cur.id
        push!(seen, cur.id)
        cur = p
    end
end

function containment_dot(d::Db; kinds = ("stratum", "family", "question"))
    keep = [c for c in d.cards if c.kind in kinds]
    keepset = Set(c.id for c in keep)
    order = sort(keep; by = c -> c.id)
    clusters = Dict{String,Vector{Card}}()
    for c in order
        push!(get!(clusters, _cluster_key(d, c), Card[]), c)
    end
    io = IOBuffer()
    println(io, "digraph containment {")
    println(io, "  graph [rankdir=LR splines=spline nodesep=0.14 ranksep=0.75 fontname=Helvetica];")
    println(io, "  node [shape=box style=\"rounded,filled\" fontname=Helvetica fontsize=9 margin=0.05 height=0.3];")
    println(io, "  edge [color=\"#c3ccd6\" arrowsize=0.55 penwidth=0.8];")
    for key in sort(collect(keys(clusters)))
        if startswith(key, "root:")
            for c in clusters[key]
                print(io, _node(c))
            end
        else
            root = d.byid[key]
            println(io, "  subgraph cluster_$(_dotq(replace(key, '/'=>'_'))) {")
            println(io, "    label=\"$(_dotq(split(key, '/'; limit=2)[2]))\"; fontsize=10; fontcolor=\"#57606a\"; style=rounded; color=\"#d8dee4\";")
            for c in clusters[key]
                print(io, "    " * strip(_node(c)))
                println(io)
            end
            println(io, "  }")
        end
    end
    for c in order, (r, t, _) in c.rel
        r == "part_of" && t in keepset || continue
        println(io, "  \"$(_dotq(c.id))\" -> \"$(_dotq(t))\";")
    end
    println(io, "}")
    return String(take!(io))
end

"""One card and its typed neighbourhood — the figure that explains the model."""
function focus_dot(d::Db, id::AbstractString; depth::Int = 1)
    haskey(d.byid, id) || error("no card $id")
    g = build_graph(d)
    keep = Set([id])
    frontier = [id]
    for _ in 1:depth
        nxt = String[]
        for x in frontier
            for (_, y) in vcat(g.out[x], g.inn[x])
                y in keep && continue
                push!(keep, y); push!(nxt, y)
            end
        end
        frontier = nxt
    end
    io = IOBuffer()
    println(io, "digraph focus {")
    println(io, "  graph [rankdir=LR nodesep=0.35 ranksep=0.9 fontname=Helvetica];")
    println(io, "  node [shape=box style=\"rounded,filled\" fontname=Helvetica fontsize=10 margin=0.08];")
    println(io, "  edge [fontname=Helvetica fontsize=8 fontcolor=\"#57606a\" color=\"#8c959f\"];")
    for cid in sort(collect(keep))
        c = d.byid[cid]
        short = length(c.title) > 34 ? c.title[1:31] * "…" : c.title
        lab = _lab(split(c.id, '/'; limit = 2)[2], short)
        println(io, "  \"$(_dotq(c.id))\" [label=\"$lab\" fillcolor=\"$(get(STATUS_FILL, c.status, "#ffffff"))\" color=\"$(KIND_COLOUR[c.kind])\" penwidth=$(cid == id ? 2 : 1)];")
    end
    for cid in sort(collect(keep)), (r, t, _) in d.byid[cid].rel
        t in keep && println(io, "  \"$(_dotq(cid))\" -> \"$(_dotq(t))\" [label=\"$r\"];")
    end
    println(io, "}")
    return String(take!(io))
end

"""Kind × status counts as a coloured table."""
function matrix_dot(d::Db)
    kinds = ["stratum", "family", "result", "method", "reference", "question", "plan"]
    stats = sort(unique([c.status for c in d.cards]))
    n_of(k, s) = Base.count(c -> c.kind == k && c.status == s, d.cards)
    io = IOBuffer()
    println(io, "digraph matrix {\n  node [shape=plaintext fontname=Helvetica];\n  m [label=<")
    println(io, "<TABLE BORDER=\"0\" CELLBORDER=\"1\" CELLSPACING=\"0\" CELLPADDING=\"6\">")
    print(io, "<TR><TD BGCOLOR=\"#f6f8fa\"><B>kind</B></TD>")
    for s in stats
        print(io, "<TD BGCOLOR=\"#f6f8fa\"><B>$s</B></TD>")
    end
    println(io, "<TD BGCOLOR=\"#f6f8fa\"><B>total</B></TD></TR>")
    for k in kinds
        tot = Base.count(c -> c.kind == k, d.cards)
        tot == 0 && continue
        print(io, "<TR><TD ALIGN=\"LEFT\" BGCOLOR=\"#f6f8fa\">$k</TD>")
        for s in stats
            n = n_of(k, s)
            bg = n == 0 ? "#ffffff" : get(STATUS_FILL, s, "#ffffff")
            print(io, "<TD BGCOLOR=\"$bg\" FIXEDSIZE=\"TRUE\" WIDTH=\"46\" HEIGHT=\"26\">", n == 0 ? "" : "<B>$n</B>", "</TD>")
        end
        println(io, "<TD BGCOLOR=\"#f6f8fa\">$tot</TD></TR>")
    end
    println(io, "</TABLE>>];\n}")
    return String(take!(io))
end

function _render(dot_src::AbstractString, dotfile::AbstractString, pngfile::AbstractString; dpi = 110)
    mkpath(dirname(dotfile)); mkpath(dirname(pngfile))
    write(dotfile, dot_src)
    dot = Sys.which("dot")
    dot === nothing && (@warn "graphviz `dot` not found: wrote $dotfile only"; return false)
    run(pipeline(`$dot -Tpng -Gdpi=$dpi $dotfile -o $pngfile`))
    return true
end

"""The card used for the anatomy figure: the canonical example if present, else the
most connected family, else whatever exists. `nothing` for an empty database."""
function focus_target(d::Db)
    haskey(d.byid, "fam/n35-centred-5-term") && return "fam/n35-centred-5-term"
    fams = [c for c in d.cards if c.kind == "family"]
    isempty(fams) || return sort(fams; by = c -> (-length(c.rel), c.id))[1].id
    return isempty(d.cards) ? nothing : d.cards[1].id
end

"""    write_visuals(d, outdir="docs/img")

Write the three figures used by the README. `.dot` sources go next to the PNGs so they
can be re-rendered without this package.
"""
function write_visuals(d::Db, outdir::AbstractString = "docs/img")
    isempty(d.cards) && return false
    ok = true
    ok &= _render(containment_dot(d), joinpath(outdir, "containment-tree.dot"), joinpath(outdir, "containment-tree.png"))
    t = focus_target(d)
    t === nothing || (ok &= _render(focus_dot(d, t), joinpath(outdir, "card-anatomy.dot"), joinpath(outdir, "card-anatomy.png")))
    ok &= _render(matrix_dot(d), joinpath(outdir, "card-matrix.dot"), joinpath(outdir, "card-matrix.png"); dpi = 130)
    return ok
end
