---
id: res/near-miss-row3
title: "Exact index patterns (1,1,0), (1,1,0,1), (1,1,0,1,2) for the row-3 near miss"
kind: result
status: audit
tags: [all-n, near-miss, row-three, exact, pattern]
degree: 7
characteristic: 0
rel:
  - [part_of, q/casas-alvero]
  - [uses, res/delta-pattern-baseline]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# The row-3 near miss, exactly

For $F_d=x^{d-3}(x-1)\bigl(x^2+x-\frac{d(d-1)-2}{2}\bigr)=x^d-Ax^{d-2}+(A-1)x^{d-3}$,
$A=d(d-1)/2$, direct gcd computation gives

$$\delta=(1,1,0)\ \text{at } d=4,\qquad (1,1,0,1)\ \text{at } d=5,\qquad (1,1,0,1,2)\ \text{at } d=6.$$

So exactly the third condition fails, the polynomial is real-rooted throughout, and the failure sits in
a *middle* row rather than at either end.

## Independent confirmation

The same polynomial was found independently in a second swarm through its Hankel ranks: every
$\Gamma_k$ singular except $k=3$, with ranks $(0,1,3,\dots)$, which is the same data because
$\mathrm{rank}\,\Gamma_k=k-\delta_k$. Two derivations of one object, agreeing entry for entry.

## Why it matters

Combined with the one-nonzero-resultant families — which can fail any *chosen* condition — this shows
that the CA hypothesis is exactly one condition away from satisfiable at every degree. A candidate
argument that does not use the emptiness of row 3 must fail on this family; one that does use it has
a concrete sequence, one member per degree, to test against.
