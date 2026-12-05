# Card schema: the small, checked vocabulary every card must fit.

const PREFIX_KIND = Dict(
    "strat" => "stratum",
    "fam"   => "family",
    "res"   => "result",
    "meth"  => "method",
    "ref"   => "reference",
    "q"     => "question",
    "plan"  => "plan",
)
const KIND_PREFIX = Dict(v => k for (k, v) in PREFIX_KIND)

const FAMILY_STATUSES = ("open", "partial", "excluded", "counterexample", "near-miss", "survey")
const STATUSES = Dict(
    "stratum"   => ("open", "partial", "closed"),
    "family"    => FAMILY_STATUSES,
    "result"    => ("proved", "conditional", "formalized", "obstruction", "modular", "audit", "retracted"),
    "method"    => ("active", "limited", "failed", "untested"),
    "reference" => ("read", "partial", "snippet-only", "unread"),
    "question"  => ("open", "partial", "answered"),
    "plan"      => ("draft", "active", "superseded"),
)

# Statuses that assert mathematical content and therefore require evidence and a result card.
const STRONG_STATUSES = Dict(
    "family" => ("excluded", "counterexample", "near-miss"),
    "result" => ("proved", "formalized", "obstruction", "modular", "audit"),
    "question" => ("answered",),
)

const REQUIRED_KEYS = ("id", "title", "kind", "status")
const SCHEMA_KEYS = Set([
    "id", "title", "kind", "status", "tags", "rel", "evidence", "refs", "support",
    "created", "updated", "note", "degree", "characteristic", "url", "links",
])

# (domain kinds, range kinds, description)
const RELS = Dict{String,Tuple{Vector{String},Vector{String},String}}(
    "part_of"       => (["family", "question", "result", "plan", "stratum"], ["stratum", "family", "question", "plan"],
                        "containment: this card is a sub-case of the target"),
    "reduces_to"    => (["family", "result"], ["family", "method"],
                        "exact transport of this family onto another one"),
    "settled_by"    => (["family", "question"], ["result"],
                        "the result card that settles this, in the result's stated scope"),
    "attacks"       => (["method", "question", "plan"], ["family", "question"],
                        "an approach currently aimed at this card"),
    "blocked_by"    => (["method", "family", "question"], ["result"],
                        "the obstruction that stops this approach or rules this family out"),
    "uses"          => (["result", "method", "plan", "question", "reference", "family"], ["method", "result", "reference"],
                        "depends on the target"),
    "supersedes"    => (["result", "family"], ["result", "family"],
                        "replaces the target's statement (the target stays for the record)"),
    "equivalent_to" => (["family", "result"], ["family", "result"],
                        "exact correspondence between the two"),
    "distinct_from" => (["result", "family", "question"], ["result", "family", "question"],
                        "reads alike but must never be merged; a note saying why is required"),
)

const SLUG_RE = r"^[a-z0-9][a-z0-9-]*$"
const TAG_RE = r"^[a-z0-9][a-z0-9-]*$"
const DATE_RE = r"^\d{4}-\d{2}-\d{2}$"

struct Card
    relpath::String                      # e.g. "db/fam/n35-centred-4-term.md", relative to db root
    id::String
    title::String
    kind::String
    status::String
    tags::Vector{String}
    rel::Vector{Tuple{String,String,String}}   # (relation, target id, note)
    evidence::Vector{Dict{String,Any}}         # in-repo artifacts (checks/…)
    refs::Vector{String}
    support::String                            # "code" | "text" | "none"
    url::String                                # reference cards: canonical link
    links::Vector{Tuple{String,String}}        # (title, url), any card
    extra::Dict{String,Any}
    body::String
end

slug(c::Card) = split(c.id, '/'; limit = 2)[2]

function _strings(v, key, path)
    v === nothing && return String[]
    v isa Vector{Any} || throw(ArgumentError("$path: `$key` must be a list"))
    all(x -> x isa AbstractString, v) || throw(ArgumentError("$path: `$key` entries must be strings"))
    return String[String(x) for x in v]
end

function _rel(v, path)
    out = Tuple{String,String,String}[]
    v === nothing && return out
    v isa Vector{Any} || throw(ArgumentError("$path: `rel` must be a list"))
    for item in v
        item isa Vector{Any} && 2 <= length(item) <= 3 ||
            throw(ArgumentError("$path: each `rel` entry must be `[relation, target-id]` or `[relation, target-id, note]`"))
        all(x -> x isa AbstractString, item) ||
            throw(ArgumentError("$path: `rel` entries must be strings"))
        note = length(item) == 3 ? String(item[3]) : ""
        push!(out, (String(item[1]), String(item[2]), note))
    end
    return out
end

function _links(v, path)
    out = Tuple{String,String}[]
    v === nothing && return out
    v isa Vector{Any} || throw(ArgumentError("$path: `links` must be a list"))
    for item in v
        item isa Dict{String,Any} && haskey(item, "url") ||
            throw(ArgumentError("$path: each `links` entry needs `url:` (and usually `title:`)"))
        url = item["url"]
        url isa AbstractString && startswith(url, "http") ||
            throw(ArgumentError("$path: link url must start with http(s): $(repr(url))"))
        push!(out, (String(get(item, "title", url)), String(url)))
    end
    return out
end

function _evidence(v, path)
    out = Dict{String,Any}[]
    v === nothing && return out
    v isa Vector{Any} || throw(ArgumentError("$path: `evidence` must be a list"))
    for item in v
        item isa Dict{String,Any} ||
            throw(ArgumentError("$path: each `evidence` entry must be a mapping with at least `path:`"))
        haskey(item, "path") || throw(ArgumentError("$path: `evidence` entry without `path:`"))
        item["path"] isa AbstractString || throw(ArgumentError("$path: `evidence.path` must be a string"))
        push!(out, item)
    end
    return out
end

function Card(relpath::AbstractString, text::AbstractString)
    fm, body = try
        parse_frontmatter(text)
    catch e
        e isa FrontMatterError && rethrow()
        rethrow()
    end
    for k in REQUIRED_KEYS
        haskey(fm, k) || throw(ArgumentError("$relpath: missing required key `$k`"))
        fm[k] isa AbstractString || throw(ArgumentError("$relpath: `$k` must be a string"))
    end
    kind = String(fm["kind"])
    haskey(KIND_PREFIX, kind) || throw(ArgumentError("$relpath: unknown kind `$kind` (expected one of $(sort(collect(keys(KIND_PREFIX)))))"))
    core = ("id", "title", "kind", "status", "tags", "rel", "evidence", "refs",
            "support", "url", "links")
    extra = Dict{String,Any}(k => v for (k, v) in fm if !(k in core))
    return Card(
        String(relpath), String(fm["id"]), String(fm["title"]), kind, String(fm["status"]),
        _strings(get(fm, "tags", nothing), "tags", relpath),
        _rel(get(fm, "rel", nothing), relpath),
        _evidence(get(fm, "evidence", nothing), relpath),
        _strings(get(fm, "refs", nothing), "refs", relpath),
        get(fm, "support", "none") isa AbstractString ? String(get(fm, "support", "none")) : "none",
        get(fm, "url", "") isa AbstractString ? String(get(fm, "url", "")) : "",
        _links(get(fm, "links", nothing), relpath),
        extra, String(body),
    )
end

"""Body wikilinks: `[[id]]` or `[[id|text]]`."""
function body_links(c::Card)
    ids = String[]
    for m in eachmatch(r"\[\[([^\]\|]+)(?:\|[^\]]*)?\]\]", c.body)
        push!(ids, strip(m[1]))
    end
    return unique(ids)
end

function body_headings(c::Card)
    out = String[]
    for line in split(c.body, '\n')
        m = match(r"^(#{1,6})\s+(.*)$", line)
        m === nothing && continue
        push!(out, strip(m[2]))
    end
    return out
end

first_paragraph(c::Card) = begin
    buf = String[]
    for line in split(c.body, '\n')
        s = strip(line)
        if isempty(s) || startswith(s, "#") || startswith(s, "---") || startswith(s, "```")
            isempty(buf) || break
            continue
        end
        push!(buf, s)
    end
    join(buf, " ")
end
