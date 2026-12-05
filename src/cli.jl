# `catlas` — the command-line surface an agent actually uses.

const USAGE = """
catlas — the Casas–Alvero family database

  catlas check [--strict] [--strict-evidence]     validate every card and the graph
  catlas build                                    regenerate build/ (index, graph, HTML browser)
  catlas show <id>                                one card, with backlinks and edge notes
  catlas query <regex> [--kind K] [--status S] [--tag T]
  catlas open [--kind K]                          open and partial fronts, by degree
  catlas stats                                    counts by kind, status, tag
  catlas graph <id> [--depth N] [--up]            local neighbourhood of a card
  catlas path <id-a> <id-b>                       shortest relation path between two cards
  catlas new <kind> <slug> [--title T]            create a card from the template
  catlas visuals                                  redraw docs/img/*.png
  catlas export dot|mmd|json|html [--out FILE]    export the graph or the browser
  catlas ls [--kind K] [--status S]               one line per card
"""

root_default() = normpath(joinpath(@__DIR__, ".."))

function _opt(args, name, default = nothing)
    i = findfirst(==(name), args)
    i === nothing && return default
    i == length(args) && error("option $name needs a value")
    return args[i+1]
end

_flag(args, name) = name in args

function _positional(args)
    out = String[]
    skip = false
    for (i, a) in enumerate(args)
        skip && (skip = false; continue)
        if a in ("--kind", "--status", "--tag", "--depth", "--out", "--title", "--root")
            skip = true; continue
        end
        startswith(a, "--") && continue
        push!(out, a)
    end
    return out
end

function _root(args)
    r = _opt(args, "--root", root_default())
    isdir(joinpath(r, "db")) || error("no db/ under $r")
    return r
end

function _print_findings(F)
    for f in F
        println(f)
    end
    nerr = count(f -> f.level == :error, F)
    nwarn = count(f -> f.level == :warn, F)
    println("\n$(nerr) error(s), $(nwarn) warning(s)")
    return nerr
end

function cmd_check(args)
    d = load_db(_root(args))
    strict = _flag(args, "--strict")
    opts = CheckOptions(; strict = strict, external_evidence = !_flag(args, "--strict-evidence"))
    F = check_db(d; opts = opts)
    strict && (F = [f.level == :warn ? Finding(:error, f.code, f.where, f.msg) : f for f in F])
    nerr = _print_findings(F)
    return nerr == 0 ? 0 : 1
end

function cmd_build(args)
    root = _root(args)
    d = load_db(root)
    F = check_db(d)
    nerr = count(f -> f.level == :error, F)
    nerr > 0 && (println(stderr, "refusing to build: $(nerr) card error(s); run `catlas check`"); return 1)
    b = joinpath(root, "build")
    mkpath(joinpath(b, "html"))
    write(joinpath(b, "index.json"), json(build_index(d)))
    write(joinpath(b, "graph.json"), json(build_graphjson(d)))
    write_dot(d, joinpath(b, "graph.dot"))
    write_mermaid(d, joinpath(b, "graph.mmd"))
    write_index_md(d, joinpath(b, "INDEX.md"))
    write_where_to_look(d, joinpath(b, "where-to-look.md"))
    write_bibliography(d, joinpath(b, "bibliography.md"))
    write_visuals(d, joinpath(root, "docs", "img"))
    # The documentation site can only serve files under docs/src/, so the browser and the
    # figures are mirrored there. One command keeps the whole site in step.
    site = joinpath(root, "docs", "src")
    write_html(d, joinpath(site, "families.html"))
    mkpath(joinpath(site, "img"))
    for f in ("containment-tree.png", "card-anatomy.png", "card-matrix.png")
        cp(joinpath(root, "docs", "img", f), joinpath(site, "img", f); force = true)
    end
    write_html(d, joinpath(b, "html", "index.html"))
    println("built $(length(d.cards)) cards → build/ (index, graph, reports, browser) and docs/ (figures, families.html)")
    return 0
end

function _edges_text(d::Db, c::Card)
    g = build_graph(d)
    out = String[]
    for (r, t, n) in c.rel
        push!(out, "→ $r $t" * (isempty(n) ? "" : "  «$n»"))
    end
    for (r, s) in get(g.inn, c.id, [])
        push!(out, "← $r $s")
    end
    return out
end

function cmd_show(args)
    d = load_db(_root(args))
    pos = _positional(args)
    isempty(pos) && error("usage: catlas show <id>")
    id = pos[1]
    c = get(d.byid, id, nothing)
    c === nothing && (println(stderr, "no card `$id`"); return 1)
    println("# $(c.title)")
    println("id: $(c.id)   kind: $(c.kind)   status: $(c.status)")
    isempty(c.tags) || println("tags: ", join(c.tags, ", "))
    for k in sort(collect(keys(c.extra)))
        println("$k: $(c.extra[k])")
    end
    for e in c.evidence
        println("evidence: ", get(e, "path", "?"), "  ", get(e, "status", ""), "  ", get(e, "cmd", ""))
    end
    isempty(c.url) || println("url: ", c.url)
    for (t, u) in c.links
        println("link: ", t, " <", u, ">")
    end
    println("support: ", c.support)
    println("\n-- edges --")
    for l in _edges_text(d, c)
        println(l)
    end
    println("\n-- body --")
    println(c.body)
    return 0
end

function cmd_ls(args)
    d = load_db(_root(args))
    kind = _opt(args, "--kind"); status = _opt(args, "--status"); tag = _opt(args, "--tag")
    for c in sort(d.cards; by = c -> c.id)
        kind === nothing || c.kind == kind || continue
        status === nothing || c.status == status || continue
        tag === nothing || tag in c.tags || continue
        println(rpad(c.id, 42), rpad(c.kind, 10), rpad(c.status, 14), c.title)
    end
    return 0
end

function cmd_query(args)
    d = load_db(_root(args))
    pos = _positional(args)
    isempty(pos) && error("usage: catlas query <regex>")
    re = Regex(pos[1], "i")
    kind = _opt(args, "--kind"); status = _opt(args, "--status"); tag = _opt(args, "--tag")
    n = 0
    for c in sort(d.cards; by = c -> c.id)
        kind === nothing || c.kind == kind || continue
        status === nothing || c.status == status || continue
        tag === nothing || tag in c.tags || continue
        hay = join([c.id, c.title, c.status, join(c.tags, " "), c.body], "\n")
        occursin(re, hay) || continue
        n += 1
        println(rpad(c.id, 42), rpad(c.status, 14), c.title)
    end
    println("\n$n hit(s)")
    return n == 0 ? 1 : 0
end

function cmd_open(args)
    d = load_db(_root(args))
    kind = _opt(args, "--kind")
    fronts = [c for c in d.cards if c.kind in ("family", "question") && c.status in ("open", "partial")]
    kind === nothing || (fronts = [c for c in fronts if c.kind == kind])
    deg(c) = get(c.extra, "degree", nothing) isa Integer ? c.extra["degree"] :
             something(_tag_degree(c), 999)
    sort!(fronts, by = c -> (c.status == "open" ? 0 : 1, deg(c), c.id))
    g = build_graph(d)
    for c in fronts
        routes = join(unique(vcat([t for (r, t, _) in c.rel if r == "attacks"],
                                  [s for (r, s) in get(g.inn, c.id, []) if r == "attacks"])), ", ")
        println(rpad(c.id, 44), rpad(c.status, 9), rpad(deg(c) == 999 ? "—" : string(deg(c)), 5),
                isempty(routes) ? "" : "via " * routes)
        note = get(c.extra, "note", "")
        note isa AbstractString && !isempty(note) && println("    ", note)
    end
    return 0
end

function cmd_stats(args)
    d = load_db(_root(args))
    g = build_graph(d)
    by(pred) = count(pred, d.cards)
    println("cards: ", length(d.cards))
    for k in sort(collect(keys(KIND_PREFIX)))
        cs = [c for c in d.cards if c.kind == k]
        isempty(cs) && continue
        st = join(["$(s):$(count(c -> c.status == s, cs))" for s in sort(unique([c.status for c in cs]))], " ")
        println("  ", rpad(k, 10), length(cs), "   ", st)
    end
    println("edges (explicit): ", sum(length(c.rel) for c in d.cards))
    println("edges (incl. body mentions): ", sum(length(v) for (_, v) in g.out))
    comps = components(g)
    println("components: ", length(comps), isempty(comps) ? "" : " (largest $(length(comps[1])))")
    tags = Dict{String,Int}()
    for c in d.cards, t in c.tags
        tags[t] = get(tags, t, 0) + 1
    end
    println("top tags: ", join([t for t in sort(collect(keys(tags)); by = t -> -tags[t])[1:min(end, 12)]], ", "))
    return 0
end

function cmd_graph(args)
    d = load_db(_root(args))
    pos = _positional(args)
    isempty(pos) && error("usage: catlas graph <id> [--depth N] [--up]")
    id = pos[1]
    haskey(d.byid, id) || (println(stderr, "no card `$id`"); return 1)
    g = build_graph(d)
    depth = something(tryparse(Int, string(_opt(args, "--depth", "2"))), 2)
    dir = _flag(args, "--up") ? :up : :down
    r = reachable(g, id; direction = dir, depth = depth)
    for (nid, dpt) in sort(collect(r); by = x -> (x[2], x[1]))
        c = d.byid[nid]
        println("  " ^ dpt, nid, "  [", c.status, "] ", c.title)
    end
    isempty(r) && println("(no neighbours in that direction)")
    return 0
end

function cmd_path(args)
    d = load_db(_root(args))
    pos = _positional(args)
    length(pos) >= 2 || error("usage: catlas path <id-a> <id-b>")
    g = build_graph(d)
    p = shortest_path(g, pos[1], pos[2])
    p === nothing && (println("no path between $(pos[1]) and $(pos[2])"); return 1)
    for (i, nid) in enumerate(p)
        print(i == 1 ? "" : "  →", " ", nid)
        i > 1 && print("   (", join([r for (r, t) in get(g.out, p[i-1], []) if t == nid], "|"), ")")
        println()
    end
    return 0
end

function cmd_new(args)
    root = _root(args)
    pos = _positional(args)
    length(pos) >= 2 || error("usage: catlas new <kind> <slug> [--title T]")
    kind, slug = pos[1], pos[2]
    haskey(KIND_PREFIX, kind) || error("unknown kind `$kind` (expected $(join(sort(collect(keys(KIND_PREFIX))), ", ")))")
    occursin(SLUG_RE, slug) || error("slug must match $(SLUG_RE)")
    prefix = KIND_PREFIX[kind]
    path = joinpath(root, "db", prefix, slug * ".md")
    isfile(path) && error("$path already exists")
    title = something(_opt(args, "--title", nothing), replace(slug, '-' => ' '))
    status = first(STATUSES[kind])
    mkpath(dirname(path))
    open(path, "w") do io
        print(io, """
---
id: $prefix/$slug
title: "$(title)"
kind: $kind
status: $status
tags: []
rel: []
evidence: []
refs: []
support: none
created: $(Dates.today())
updated: $(Dates.today())
---

# $(title)

Status: **$status**. One paragraph saying exactly what this card is and what its scope is.

## What is known

## Evidence

## Open

""")
    end
    println("created $path")
    return 0
end

function cmd_visuals(args)
    d = load_db(_root(args))
    ok = write_visuals(d, joinpath(_root(args), "docs", "img"))
    println(ok ? "wrote docs/img/{containment-tree,card-anatomy,card-matrix}.png (+ .dot)" :
                 "graphviz not found: .dot sources written to docs/img/")
    return 0
end

function cmd_export(args)
    d = load_db(_root(args))
    pos = _positional(args)
    isempty(pos) && error("usage: catlas export dot|mmd|json|html [--out FILE]")
    fmt = pos[1]; out = _opt(args, "--out")
    tmp = out === nothing ? tempname() : out
    fmt == "dot" ? write_dot(d, tmp) : fmt == "mmd" ? write_mermaid(d, tmp) :
        fmt == "json" ? write(tmp, json(build_graphjson(d))) :
        fmt == "html" ? write_html(d, tmp) : error("unknown format $fmt")
    if out === nothing
        print(read(tmp, String)); rm(tmp; force = true)
    else
        println("wrote $out")
    end
    return 0
end

function main(argv = ARGS)
    isempty(argv) && (print(USAGE); return 0)
    cmd, args = argv[1], argv[2:end]
    try
        cmd == "check" && return cmd_check(args)
        cmd == "build" && return cmd_build(args)
        cmd == "show" && return cmd_show(args)
        cmd == "ls" && return cmd_ls(args)
        cmd == "query" && return cmd_query(args)
        cmd == "open" && return cmd_open(args)
        cmd == "stats" && return cmd_stats(args)
        cmd == "graph" && return cmd_graph(args)
        cmd == "path" && return cmd_path(args)
        cmd == "new" && return cmd_new(args)
        cmd == "export" && return cmd_export(args)
        cmd == "visuals" && return cmd_visuals(args)
        cmd in ("help", "-h", "--help") && (print(USAGE); return 0)
        println(stderr, "unknown command `$cmd`"); print(USAGE); return 2
    catch e
        e isa ArgumentError || e isa ErrorException || e isa FrontMatterError || rethrow()
        println(stderr, "catlas: ", sprint(showerror, e))
        return 2
    end
end
