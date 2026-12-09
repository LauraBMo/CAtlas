using CAtlas
using Test

const ROOT = normpath(joinpath(@__DIR__, ".."))

@testset "front matter parser" begin
    fm, body = CAtlas.parse_frontmatter("---\na: 1\nb: [x, y]\nrel:\n  - [part_of, strat/x]\n---\nbody\n")
    @test fm["a"] == 1
    @test fm["b"] == ["x", "y"]
    @test fm["rel"][1] == ["part_of", "strat/x"]
    @test strip(body) == "body"
    @test_throws CAtlas.FrontMatterError CAtlas.parse_frontmatter("no front matter")
    @test_throws CAtlas.FrontMatterError CAtlas.parse_frontmatter("---\na: 1\n")
    @test_throws CAtlas.FrontMatterError CAtlas.parse_frontmatter("---\na: 1\n\ta: 2\n---\n")
    @test_throws CAtlas.FrontMatterError CAtlas.parse_frontmatter("---\na: 1\na: 2\n---\n")

    fm, _ = CAtlas.parse_frontmatter("""---
url: "https://example.org/x"
links:
  - title: "A source"
    url: "https://example.org/y"
support: code
---
""")
    @test fm["url"] == "https://example.org/x"
    @test fm["links"][1]["title"] == "A source"
end

@testset "card rejects bad links" begin
    @test_throws ArgumentError CAtlas.Card("db/res/x.md",
        "---\nid: res/x\ntitle: t\nkind: result\nstatus: proved\nlinks:\n  - title: x\n    url: \"not-a-url\"\n---\n")
    @test_throws ArgumentError CAtlas.Card("db/res/x.md",
        "---\nid: res/x\ntitle: t\nkind: result\nstatus: proved\nlinks:\n  - title: x\n---\n")
end

@testset "the shipped database" begin
    d = load_db(ROOT)
    @test length(d.cards) >= 150
    @test all(c -> c.relpath == joinpath("db", split(c.id, '/')[1], split(c.id, '/')[2] * ".md"), d.cards)

    F = check_db(d)
    errs = [f for f in F if f.level == :error]
    for e in errs
        @info "error" e.code e.where e.msg
    end
    @test isempty(errs)

    # `catlas check --strict`: CI runs only Pkg.test(), so this is where warnings are enforced
    warns = [f for f in F if f.level == :warn]
    for w in warns
        @info "warning" w.code w.where w.msg
    end
    @test isempty(warns)

    g = build_graph(d)
    @test length(CAtlas.components(g)) == 1
    @test isempty(CAtlas.relation_cycles(g, "part_of"))

    # every strong family claim reaches a result card
    unanchored = [c.id for c in d.cards
                  if c.kind == "family" && c.status in ("excluded", "counterexample", "near-miss")
                  && !any(t -> d.byid[t].kind == "result",
                          [t for (r, t, _) in c.rel if r == "settled_by" && haskey(d.byid, t)])]
    @test isempty(unanchored)

    # no leftovers of the session-era provenance
    @test !isfile(joinpath(ROOT, "data", "reports.tsv"))
end

@testset "provenance fields" begin
    d = load_db(ROOT)
    for c in d.cards
        @test c.support in ("code", "text", "none")
        if c.support == "code"
            @test any(e -> startswith(String(e["path"]), "checks/"), c.evidence)
        end
        for (t, u) in c.links
            @test startswith(u, "http")
            @test !isempty(t)
        end
        if c.kind == "reference" && !isempty(c.url)
            @test startswith(c.url, "http")
        end
    end
    # reference cards carry a link
    @test all(c -> !isempty(c.url) || !isempty(c.links), [c for c in d.cards if c.kind == "reference"])
end

@testset "in-repo checks exist" begin
    d = load_db(ROOT)
    for c in d.cards, e in c.evidence
        p = String(e["path"])
        startswith(p, "checks/") || continue
        @test isfile(joinpath(ROOT, p))
    end
    @test isfile(joinpath(ROOT, "checks", "r-le-4", "run.sh"))
end

@testset "exporters" begin
    d = load_db(ROOT)
    mktempdir() do tmp
        write(joinpath(tmp, "index.json"), CAtlas.json(build_index(d)))
        CAtlas.write_dot(d, joinpath(tmp, "g.dot"))
        CAtlas.write_mermaid(d, joinpath(tmp, "g.mmd"))
        CAtlas.write_html(d, joinpath(tmp, "index.html"))
        for f in ("index.json", "g.dot", "g.mmd", "index.html")
            @test isfile(joinpath(tmp, f))
        end
        html = read(joinpath(tmp, "index.html"), String)
        @test occursin("id=\"tabgraph\"", html)      # the graph tab is part of the page
        @test occursin("katex", html)                # maths rendering is wired
        # the graph library is inlined, not fetched: the page must work offline
        for f in CAtlas.VENDOR_JS
            @test occursin(read(joinpath(CAtlas.ASSETS_DIR, "vendor", f), String), html)
        end
        @test occursin(read(joinpath(CAtlas.ASSETS_DIR, "graph.js"), String), html)
        @test !occursin(r"<script[^>]*src=[^>]*cytoscape", html)
        @test occursin("\"cards\"", read(joinpath(tmp, "index.json"), String))
    end
end

@testset "math survives markdown" begin
    out = CAtlas._inline2("a **b** \$x_1^2\$ c")
    @test occursin("<strong>b</strong>", out)
    @test occursin("class=\"math\"", out)
    @test occursin("x_1^2", out)                     # underscores untouched inside maths
    @test !occursin("\$", out)
end
