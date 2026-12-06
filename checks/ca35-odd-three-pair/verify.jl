# Exact re-check of res/ca35-odd-three-pair-full-support.
#
# f(x) = x^r g(x^2), g = (y-U)^p (y-V)^q (y-W)^s, m = p+q+s ∈ 5:8, r = 35-2m.
# For every multiplicity partition and every labelled rung-to-pair assignment, the univariate
# polynomials left after U = 1 and the top-rung solve for W must have a unit gcd over QQ.
# All arithmetic is exact (Nemo/FLINT); see CasasAlvero.three_pair_ledger for the method.

using CasasAlvero, Nemo

const N = 35
const MS = 5:8

partitions(m) = [(p, q, s) for p in m:-1:1 for q in p:-1:1 for s in q:-1:1 if p + q + s == m]
compositions(m) = [(p, q, s) for p in 1:m for q in 1:m for s in 1:m if p + q + s == m]

fmt_uses(u) = join(["$k:$(u[k])" for k in sort(collect(keys(u)))], " ")

function ledger(cases)
    rows = [three_pair_ledger(N, c) for c in cases]
    for L in rows
        println(rpad("m=$(L.m) $(L.mults)", 18), rpad("systems=$(L.systems)", 15),
                rpad("unit=$(L.unit_gcd)", 12), rpad("zero=$(L.zero_branches)", 8),
                rpad("ids=$(L.identities)", 7), rpad("struct=$(L.structure)", 13),
                rpad("top=$(Int.(numerator.(L.top_coeffs)))", 22), "uses ", fmt_uses(L.uses))
    end
    return rows
end

checks = Pair{String,Bool}[]
check(name, ok) = (push!(checks, name => ok); println(ok ? "PASS  " : "FAIL  ", name))

println("== partitions (the card's ledger: p ≥ q ≥ s)")
P = ledger(reduce(vcat, partitions.(MS)))
println()
check("14 multiplicity partitions", length(P) == 14)
check("44,226 labelled systems", sum(L.systems for L in P) == 44_226)
check("every system has a unit QQ-gcd", all(L -> L.unit_gcd == L.systems, P))
check("no identically zero branch", all(L -> L.zero_branches == 0, P))
check("96 Hasse identities h_k(x^2) == H_k f", sum(L.identities for L in P) == 96)
check("x = 0 witnesses exactly the non-rung derivatives", all(L -> L.structure, P))
check("top rung W-coefficients are -s, -s, 595-s",
      all(L -> L.top_coeffs == QQ.([-L.mults[3], -L.mults[3], binomial(N, 2) - L.mults[3]]), P))

println("\n== all ordered compositions (beyond the card: every choice of which pair is scaled to 1)")
C = ledger(reduce(vcat, compositions.(MS)))
println()
check("52 ordered compositions", length(C) == 52)
check("179,334 labelled systems, every one with a unit QQ-gcd",
      sum(L.systems for L in C) == 179_334 && all(L -> L.unit_gcd == L.systems, C))
check("no identically zero branch (compositions)", all(L -> L.zero_branches == 0, C))

npass = count(last, checks)
println("\nRESULT: $npass / $(length(checks)) checks passed")
exit(npass == length(checks) ? 0 : 1)
