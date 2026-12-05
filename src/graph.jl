# Graph view over the card database.  Edges come from front-matter `rel` and,
# as untyped `mentions`, from `[[wikilinks]]` in the body.

struct Graph
    nodes::Vector{String}
    out::Dict{String,Vector{Tuple{String,String}}}   # id => [(rel, target)]
    inn::Dict{String,Vector{Tuple{String,String}}}   # id => [(rel, source)]
end

function build_graph(d::Db; mentions::Bool = true)
    out = Dict{String,Vector{Tuple{String,String}}}(c.id => Tuple{String,String}[] for c in d.cards)
    inn = Dict{String,Vector{Tuple{String,String}}}(c.id => Tuple{String,String}[] for c in d.cards)
    for c in d.cards
        for (r, t, _) in c.rel
            haskey(out, t) || continue
            push!(out[c.id], (r, t)); push!(inn[t], (r, c.id))
        end
        if mentions
            for t in body_links(c)
                haskey(out, t) || t == c.id && continue
                haskey(out, t) || continue
                push!(out[c.id], ("mentions", t)); push!(inn[t], ("mentions", c.id))
            end
        end
    end
    for k in keys(out)
        sort!(out[k]); sort!(inn[k])
    end
    return Graph(sort([c.id for c in d.cards]), out, inn)
end

neighbours(g::Graph, id::AbstractString) =
    unique(vcat([t for (_, t) in get(g.out, id, [])], [s for (_, s) in get(g.inn, id, [])]))

"""Undirected connected components, largest first."""
function components(g::Graph)
    seen = Set{String}(); comps = Vector{Vector{String}}()
    for n in g.nodes
        n in seen && continue
        comp = String[]; stack = [n]; push!(seen, n)
        while !isempty(stack)
            x = pop!(stack); push!(comp, x)
            for y in neighbours(g, x)
                y in seen && continue
                push!(seen, y); push!(stack, y)
            end
        end
        push!(comps, sort(comp))
    end
    sort!(comps; by = length, rev = true)
    return comps
end

"""Breadth-first shortest path in the undirected graph, or `nothing`."""
function shortest_path(g::Graph, a::AbstractString, b::AbstractString)
    a == b && return String[a]
    (haskey(g.out, a) && haskey(g.out, b)) || return nothing
    prev = Dict{String,String}(); seen = Set([a]); q = [a]
    while !isempty(q)
        x = popfirst!(q)
        for y in neighbours(g, x)
            y in seen && continue
            prev[y] = x; push!(seen, y)
            if y == b
                path = [b]
                while path[end] != a
                    push!(path, prev[path[end]])
                end
                return reverse(path)
            end
            push!(q, y)
        end
    end
    return nothing
end

"""Cycles in the sub-graph of one relation, e.g. `part_of`."""
function relation_cycles(g::Graph, rel::AbstractString)
    succ = Dict{String,Vector{String}}(n => String[] for n in g.nodes)
    for n in g.nodes, (r, t) in get(g.out, n, [])
        r == rel && push!(succ[n], t)
    end
    colour = Dict{String,Int}(n => 0 for n in g.nodes)   # 0 white, 1 grey, 2 black
    cycles = Vector{Vector{String}}()
    function dfs(u, stack)
        colour[u] = 1; push!(stack, u)
        for v in succ[u]
            if colour[v] == 1
                i = findfirst(==(v), stack)
                i === nothing || push!(cycles, vcat(stack[i:end], [v]))
            elseif colour[v] == 0
                dfs(v, stack)
            end
        end
        colour[u] = 2; pop!(stack)
    end
    for n in g.nodes
        colour[n] == 0 && dfs(n, String[])
    end
    return cycles
end

function reachable(g::Graph, start::AbstractString; direction::Symbol = :down, depth::Int = typemax(Int))
    seen = Dict{String,Int}(start => 0); frontier = [start]; d = 0
    while !isempty(frontier) && d < depth
        d += 1
        next = String[]
        for x in frontier
            nbrs = direction === :down ? [t for (_, t) in get(g.out, x, [])] :
                                         [s for (_, s) in get(g.inn, x, [])]
            for y in nbrs
                haskey(seen, y) && continue
                seen[y] = d; push!(next, y)
            end
        end
        frontier = next
    end
    delete!(seen, start)
    return seen
end
