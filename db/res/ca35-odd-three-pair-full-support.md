---
id: res/ca35-odd-three-pair-full-support
title: "Degree 35: full-support odd three-pair forms excluded by exact univariate gcds"
kind: result
status: proved
tags: [proved, degree-35, opposite-pairs, exact-gcd, structured-family]
degree: 35
characteristic: 0
rel:
  - [distinct_from, res/ca35-five-term-resultant-proofs, "The odd three-pair theorem has six through nine terms and a multiplicative opposite-pair structure, not the centered five-term support hypothesis."]
refs: []
support: code
evidence:
  - path: checks/ca35-odd-three-pair/verify.jl
    cmd: "cd checks/ca35-odd-three-pair && ./run.sh"
    status: pass
    sha256: "fbef6afa988a7d3be910b373f3e22f4c5f3b030d259edd2fba6f96075eaf2bca"
created: 2026-12-03
updated: 2026-12-06
---

# Full-support odd three-pair forms

For $m\in\{5,6,7,8\}$, let $p+q+s=m$ with $p,q,s\ge1$, put $r=35-2m$, and define
$$g(y)=(y-U)^p(y-V)^q(y-W)^s=\sum_{i=0}^m c_i y^i,\qquad f(x)=x^r g(x^2).$$
If every $c_0,\ldots,c_{m-1}$ is nonzero, then $f$ is not a Casas–Alvero polynomial over
any algebraically closed characteristic-zero field. It has exactly $m+1\in\{6,7,8,9\}$
nonzero terms. Pair collisions are included; no stated root-separation hypothesis is needed.

Oddness identifies opposite-sign Hasse evaluations. After $U=1$ scaling, the top informative
rung is linear in $W$ with coefficient $-s$ or $595-s$, both nonzero. Substitution in the
other squared-root Hasse equations leaves univariate polynomials over $\mathbb Q$ for each
labelled rung-to-pair assignment. All 14 multiplicity partitions and all 44,226 labelled
systems have unit $\mathbb Q$-gcd, with no identically zero branch. The independently
generated SymPy and Sage ledgers agree on every partition case-stream digest and gcd-use
histogram. All 96 direct Hasse identity checks passed.

An independent Julia re-implementation (`checks/ca35-odd-three-pair`, Nemo/FLINT, sharing no code
with the SymPy and Sage ledgers) reproduces the 14 partitions, the 44,226 unit-gcd systems, the
absence of zero branches and the 96 identities, and extends the gcd ledger to all 52 ordered
compositions (179,334 systems), so the result does not depend on which pair is scaled to $U=1$.

This is an exact structured-family exclusion **outside the completed five-term class**. Missing
inner coefficients, four or more opposite pairs, non-opposite orbits and arbitrary-support CA35
are not covered. The four-pair export in the report is explicitly an unresolved search system,
not a candidate or near-hit.
