# Loading a card database from disk.

struct Db
    root::String
    cards::Vector{Card}
    byid::Dict{String,Card}
end

function load_db(root::AbstractString = ".")
    dbdir = joinpath(root, "db")
    isdir(dbdir) || error("no `db/` directory under $(abspath(root))")
    cards = Card[]
    for prefix in sort(collect(keys(PREFIX_KIND)))
        dir = joinpath(dbdir, prefix)
        isdir(dir) || continue
        for f in sort(readdir(dir))
            endswith(f, ".md") || continue
            path = joinpath("db", prefix, f)
            text = read(joinpath(root, path), String)
            try
                push!(cards, Card(path, text))
            catch e
                e isa ArgumentError && error("failed to load $(path): " * e.msg)
                rethrow()
            end
        end
    end
    byid = Dict{String,Card}(c.id => c for c in cards)
    return Db(String(root), cards, byid)
end

edges_with_notes(d::Db) = begin
    out = Tuple{String,String,String}[]
    for c in d.cards
        for (r, t, n) in c.rel
            push!(out, (r, c.id, t, n))
        end
    end
    out
end
