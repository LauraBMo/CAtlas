# Minimal, strict YAML-subset parser for card front matter.
#
# Supported: block mappings, block sequences, inline sequences `[a, b]`,
# single/double quoted scalars, integers, booleans, null.  Rejected on purpose:
# tabs, flow mappings `{...}`, anchors, multi-line scalars, duplicate keys.
# A card's front matter must stay machine-checkable, so the parser fails loudly
# instead of guessing.

struct FrontMatterError <: Exception
    line::Int
    msg::String
end

Base.showerror(io::IO, e::FrontMatterError) =
    print(io, "front matter line ", e.line, ": ", e.msg)

struct Tok
    indent::Int
    text::String
    ln::Int
end

const _KEY_RE = r"^([A-Za-z_][A-Za-z0-9_-]*):(?:\s(.*))?$"

function _strip_comment(s::AbstractString)
    inq = false
    q = '\0'
    for (i, c) in pairs(s)
        if inq
            c == q && (inq = false)
        elseif c == '"' || c == '\''
            inq = true; q = c
        elseif c == '#' && (i == 1 || s[prevind(s, i)] == ' ')
            return rstrip(s[1:prevind(s, i)])
        end
    end
    return String(s)
end

function _tokenize(text::AbstractString)
    toks = Tok[]
    for (n, raw) in enumerate(split(text, '\n'))
        occursin('\t', raw) && throw(FrontMatterError(n, "tab character (indent with spaces)"))
        line = _strip_comment(rstrip(raw, '\r'))
        isempty(strip(line)) && continue
        indent = length(line) - length(lstrip(line))
        push!(toks, Tok(indent, String(strip(line)), n))
    end
    return toks
end

function _unquote(s::AbstractString, ln::Int)
    s = strip(s)
    if length(s) >= 2 && ((startswith(s, '"') && endswith(s, '"')) ||
                          (startswith(s, '\'') && endswith(s, '\'')))
        inner = s[2:prevind(s, lastindex(s))]
        if startswith(s, '"')
            inner = replace(inner, "\\\"" => "\"", "\\\\" => "\\", "\\n" => "\n")
        end
        return inner
    elseif startswith(s, '"') || startswith(s, '\'')
        throw(FrontMatterError(ln, "unterminated quoted string"))
    end
    return String(s)
end

function _scalar(s::AbstractString, ln::Int)
    s = strip(s)
    if startswith(s, '[') && endswith(s, ']')
        inner = strip(s[2:prevind(s, lastindex(s))])
        isempty(inner) && return Any[]
        parts = _split_inline(inner, ln)
        return Any[_scalar(p, ln) for p in parts]
    elseif startswith(s, '{')
        throw(FrontMatterError(ln, "flow mappings `{...}` are not supported"))
    elseif s in ("~", "null")
        return nothing
    elseif s == "true"
        return true
    elseif s == "false"
        return false
    elseif occursin(r"^-?\d+$", s)
        return parse(Int, s)
    end
    return _unquote(s, ln)
end

function _split_inline(s::AbstractString, ln::Int)
    out = String[]; buf = IOBuffer(); inq = false; q = '\0'
    for c in s
        if inq
            print(buf, c); c == q && (inq = false)
        elseif c == '"' || c == '\''
            inq = true; q = c; print(buf, c)
        elseif c == ','
            push!(out, strip(String(take!(buf))))
        else
            print(buf, c)
        end
    end
    inq && throw(FrontMatterError(ln, "unterminated quote in inline sequence"))
    last = strip(String(take!(buf)))
    isempty(last) || push!(out, last)
    return out
end

function _parse_block(toks::Vector{Tok}, i::Int, indent::Int)
    i > length(toks) && return nothing, i
    toks[i].indent < indent && return nothing, i
    return startswith(toks[i].text, "- ") ? _parse_seq(toks, i, toks[i].indent) :
                                            _parse_map(toks, i, toks[i].indent)
end

function _parse_map(toks::Vector{Tok}, i::Int, indent::Int)
    d = Dict{String,Any}()
    while i <= length(toks) && toks[i].indent == indent && !startswith(toks[i].text, "- ")
        t = toks[i]
        m = match(_KEY_RE, t.text)
        m === nothing && throw(FrontMatterError(t.ln, "expected `key: value`, got $(repr(t.text))"))
        key = m[1]; rest = m[2]
        haskey(d, key) && throw(FrontMatterError(t.ln, "duplicate key `$key`"))
        i += 1
        if rest === nothing || isempty(strip(rest))
            val, i = (i <= length(toks) && toks[i].indent > indent) ?
                     _parse_block(toks, i, toks[i].indent) : (nothing, i)
            d[key] = val
        else
            d[key] = _scalar(rest, t.ln)
        end
        i <= length(toks) && toks[i].indent > indent &&
            throw(FrontMatterError(toks[i].ln, "unexpected indentation under `$key`"))
    end
    return d, i
end

function _parse_seq(toks::Vector{Tok}, i::Int, indent::Int)
    v = Any[]
    while i <= length(toks) && toks[i].indent == indent && startswith(toks[i].text, "- ")
        t = toks[i]
        rest = strip(t.text[2:end])
        if isempty(rest)
            i += 1
            val, i = (i <= length(toks) && toks[i].indent > indent) ?
                     _parse_block(toks, i, toks[i].indent) : (nothing, i)
            push!(v, val)
        elseif occursin(_KEY_RE, rest)
            toks[i] = Tok(indent + 2, rest, t.ln)   # virtual first line of item map
            val, i = _parse_map(toks, i, indent + 2)
            push!(v, val)
        else
            push!(v, _scalar(rest, t.ln)); i += 1
        end
    end
    return v, i
end

"""
    parse_frontmatter(text) -> (Dict, body)

Split a card file into its front matter mapping and the markdown body.
"""
function parse_frontmatter(text::AbstractString)
    lines = split(text, '\n'; keepempty = true)
    startswith(strip(first(lines, 1)[1]), "---") ||
        throw(FrontMatterError(1, "file must start with `---`"))
    stop = findfirst(i -> strip(lines[i]) == "---" && i > 1, eachindex(lines))
    stop === nothing && throw(FrontMatterError(1, "unterminated front matter (no closing `---`)"))
    yaml = join(lines[2:stop-1], '\n')
    body = join(lines[stop+1:end], '\n')
    toks = _tokenize(yaml)
    isempty(toks) && throw(FrontMatterError(2, "empty front matter"))
    d, i = _parse_block(toks, 1, toks[1].indent)
    i <= length(toks) && throw(FrontMatterError(toks[i].ln, "trailing content after block"))
    d isa Dict{String,Any} || throw(FrontMatterError(2, "front matter must be a mapping"))
    return d, body
end
