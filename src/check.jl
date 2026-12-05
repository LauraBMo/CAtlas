# Validation rules.  Every rule has a stable code so an agent can look it up in
# SCHEMA.md and so CI can assert on it.

struct Finding
    level::Symbol        # :error or :warn
    code::String
    where::String
    msg::String
end

Base.show(io::IO, f::Finding) =
    print(io, f.level == :error ? "ERROR" : "WARN ", " ", f.code, "  ", f.where, "\n      ", f.msg)

struct CheckOptions
    strict::Bool
    external_evidence::Bool   # tolerate evidence paths that this checkout lacks
end
CheckOptions(; strict = false, external_evidence = true) = CheckOptions(strict, external_evidence)

function check_db(d::Db; opts::CheckOptions = CheckOptions())
    F = Finding[]
    err(code, where, msg) = push!(F, Finding(:error, code, where, msg))
    warn(code, where, msg) = push!(F, Finding(:warn, code, where, msg))
    root = d.root

    # ---- identity: id <-> path <-> kind -------------------------------------
    seen_ids = Dict{String,String}()
    seen_titles = Dict{String,String}()
    for c in d.cards
        if haskey(seen_ids, c.id)
            err("E001", c.relpath, "duplicate id `$(c.id)` (also $(seen_ids[c.id]))")
        else
            seen_ids[c.id] = c.relpath
        end
        haskey(seen_titles, c.title) || (seen_titles[c.title] = c.relpath)
        parts = split(c.id, '/'; limit = 2)
        if length(parts) != 2
            err("E002", c.relpath, "id `$(c.id)` must look like `<prefix>/<slug>`")
        else
            prefix, sl = parts
            haskey(PREFIX_KIND, prefix) ||
                err("E003", c.relpath, "unknown id prefix `$prefix` (expected $(join(sort(collect(keys(PREFIX_KIND))), ", ")))")
            haskey(KIND_PREFIX, c.kind) && KIND_PREFIX[c.kind] != prefix &&
                err("E003", c.relpath, "kind `$(c.kind)` must use prefix `$(KIND_PREFIX[c.kind])`, id has `$prefix`")
            occursin(SLUG_RE, sl) || err("E004", c.relpath, "slug `$sl` must match $(SLUG_RE)")
            expected = joinpath("db", prefix, sl * ".md")
            c.relpath == expected ||
                err("E002", c.relpath, "file must be `$expected` for id `$(c.id)`")
        end
        for k in sort(collect(keys(c.extra)))
            (k in SCHEMA_KEYS || startswith(k, "x-")) && continue
            warn("W010", c.relpath, "non-schema front-matter key `$k` (use `x-$k` to declare an extension)")
        end
    end

    # ---- status vocabulary --------------------------------------------------
    for c in d.cards
        haskey(STATUSES, c.kind) || continue
        c.status in STATUSES[c.kind] ||
            err("E005", c.relpath, "status `$(c.status)` not allowed for kind `$(c.kind)` (allowed: $(join(STATUSES[c.kind], ", ")))")
        for t in c.tags
            occursin(TAG_RE, t) || err("E012", c.relpath, "tag `$t` must match $(TAG_RE)")
        end
        length(unique(c.tags)) == length(c.tags) || warn("W011", c.relpath, "duplicate tags")
        for key in ("created", "updated")
            haskey(c.extra, key) && !(c.extra[key] isa AbstractString && occursin(DATE_RE, c.extra[key])) &&
                err("E015", c.relpath, "`$key` must be a YYYY-MM-DD string")
        end
        if haskey(c.extra, "created") && haskey(c.extra, "updated") &&
           c.extra["created"] isa AbstractString && c.extra["updated"] isa AbstractString &&
           c.extra["created"] > c.extra["updated"]
            warn("W012", c.relpath, "`updated` precedes `created`")
        end
        isempty(strip(c.body)) && warn("W001", c.relpath, "empty body")
    end

    # ---- explicit edges -----------------------------------------------------
    for c in d.cards, (r, t, note) in c.rel
        if !haskey(RELS, r)
            err("E007", c.relpath, "unknown relation `$r` (see SCHEMA.md)")
            continue
        end
        if c.id == t
            err("E006", c.relpath, "self-edge `$r`")
            continue
        end
        if !haskey(d.byid, t)
            err("E006", c.relpath, "unresolved `$r` target `$t`")
            continue
        end
        dom, ran, _ = RELS[r]
        c.kind in dom || err("E008", c.relpath, "`$r` not allowed from kind `$(c.kind)` (domain: $(join(dom, ", ")))")
        tk = d.byid[t].kind
        tk in ran || err("E008", c.relpath, "`$r` not allowed to kind `$tk` (range: $(join(ran, ", ")))")
        if r == "distinct_from" && length(strip(note)) < 10
            err("E009", c.relpath, "`distinct_from $t` needs a third element: the note saying why the two must not be merged")
        end
    end

    # ---- wikilinks ----------------------------------------------------------
    for c in d.cards, t in body_links(c)
        haskey(d.byid, t) || err("E016", c.relpath, "body link `[[$t]]` resolves to no card")
    end

    # ---- refs are reference cards ------------------------------------------
    for c in d.cards, r in c.refs
        if !haskey(d.byid, r)
            err("E017", c.relpath, "`refs` entry `$r` resolves to no card")
        elseif d.byid[r].kind != "reference"
            err("E018", c.relpath, "`refs` entry `$r` is a $(d.byid[r].kind), not a reference card")
        end
    end

    # ---- support, url, links ------------------------------------------------
    for c in d.cards
        c.support in ("code", "text", "none") ||
            err("E027", c.relpath, "`support` must be `code`, `text` or `none`, got `$(c.support)`")
        if c.support == "code"
            any(e -> startswith(String(e["path"]), "checks/"), c.evidence) ||
                err("E028", c.relpath, "`support: code` needs an `evidence:` path under checks/")
        end
        if c.kind == "reference"
            isempty(c.url) && warn("W013", c.relpath, "reference card without `url:` — no external link")
            !isempty(c.url) && !startswith(c.url, "http") &&
                err("E029", c.relpath, "`url` must start with http(s)")
        end
        for (t, u) in c.links
            startswith(u, "http") || err("E029", c.relpath, "link `$(t)` has a non-http url")
        end
    end

    # ---- evidence -----------------------------------------------------------
    for c in d.cards
        for e in c.evidence
            p = e["path"]
            external = get(e, "external", false) === true
            full = isabspath(p) ? p : normpath(joinpath(root, p))
            if !isfile(full) && !isdir(full)
                if external && opts.external_evidence
                    warn("W002", c.relpath, "evidence `$p` is external and absent from this checkout")
                else
                    err("E026", c.relpath, "evidence path `$p` does not exist (mark `external: true` for material outside the repo)")
                end
            elseif haskey(e, "sha256") && isfile(full)
                want = lowercase(String(e["sha256"]))
                got = _sha256(full)
                got == want || err("E021", c.relpath, "evidence `$p` sha256 is $(got), card says $(want)")
            end
            haskey(e, "status") && !(String(e["status"]) in ("pass", "fail", "skip", "na", "unknown")) &&
                err("E022", c.relpath, "evidence `status` must be pass|fail|skip|na|unknown")
        end
    end

    # ---- strong claims must be anchored ------------------------------------
    for c in d.cards
        allowed = get(STRONG_STATUSES, c.kind, ())
        c.status in allowed || continue
        if c.support == "code"
            isempty(c.evidence) &&
                err("E023", c.relpath, "`support: code` needs at least one `evidence:` entry")
        elseif c.support == "none"
            warn("W014", c.relpath, "status `$(c.status)` with `support: none`: nothing in the card, the repo or the literature backs it")
        end
        if c.kind == "family"
            any(t -> d.byid[t].kind == "result", [t for (r, t, _) in c.rel if r == "settled_by" && haskey(d.byid, t)]) ||
                err("E024", c.relpath, "status `$(c.status)` needs a `settled_by` edge to a result card")
        end
    end

    # ---- graph-level --------------------------------------------------------
    g = build_graph(d)
    for comp in components(g)[2:end]
        warn("W003", join(comp[1:min(end, 3)], ", "), "$(length(comp))-card component connected to nothing else")
    end
    for n in g.nodes
        isempty(g.out[n]) && isempty(g.inn[n]) &&
            warn("W004", n, "isolated card: no edges in or out")
    end
    for cyc in relation_cycles(g, "part_of")
        err("E010", cyc[1], "`part_of` cycle: " * join(cyc, " -> "))
    end
    for cyc in relation_cycles(g, "supersedes")
        err("E025", cyc[1], "`supersedes` cycle: " * join(cyc, " -> "))
    end
    for c in d.cards
        c.kind == "family" || continue
        placed = any(c.rel) do (r, t, _)
            r == "part_of" && haskey(d.byid, t) && d.byid[t].kind in ("stratum", "family", "question")
        end
        placed || warn("W005", c.relpath, "family card with no `part_of` edge: not placed in the containment tree")
    end
    sort!(F, by = f -> (f.level == :error ? 0 : 1, f.code, f.where))
    return F
end

_sha256(path::AbstractString) = bytes2hex(SHA.sha256(read(path)))
