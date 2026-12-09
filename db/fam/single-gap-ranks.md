---
id: fam/single-gap-ranks
title: "x^d − A x^(d−r): exactly one nonsingular Γ, gap at any r"
kind: family
status: near-miss
tags: [all-n, near-miss, hanken, gamma, gap]
characteristic: 0
rel:
  - [part_of, q/casas-alvero]
  - [settled_by, res/hankel-single-gap-ranks]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# $x^d-Ax^{d-r}$

Two parameters, $1\le r<d$ and $A\ne0$. Satisfies $\operatorname{rank}\Gamma_k<k$ for every
$k\ne r$ and is full-rank exactly at $r$, with the closed determinant
$(-1)^{(r+1)(2d-r)/2}(\binom dr-1)^rA^d/\binom dr^d$ (see [[res/hankel-single-gap-ranks]]).

The point of the family is that the gap can be **placed**: there is no obstruction, at any index, to
a single nonsingular matrix in an otherwise singular flag. Every propagation heuristic therefore
fails at every index, and any argument from ranks must use a genuinely cross-index comparison.

Distinct from `fam/rung-falsifiers`: there the failing object is a *resultant* $R_m$ and the family is
$x^m(x^{d-m}-1)$; here the failing object is a *Hankel determinant* $\Gamma_r$ in the moment
coordinates, and the two indices are related by $r=d-m$. The two families are different polynomials
and the coincidence of "one failure at a place you choose" is exactly the kind of thing that must not
be merged.
