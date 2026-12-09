---
id: res/equal-quadratic-remaining-four
title: "All four remaining arbitrary-m quadratic-block allocations are excluded"
kind: result
status: proved
tags: [quadratic-block, sign-partitions, original-cofactor, eliminant]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/quadratic-equal-block-resultants]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# Three sign partitions and one new original cofactor

For $G=X^2(X-d)(X-c)^\nu R^m$ with monic quadratic $R$, $m\ge1$, $\nu\ge3$, and exact separated
centres, the allocations $(0,0),(c,d),(c,c)$ are excluded by explicit integer-sign partitions:

* for $(0,0)$, small $m=1,2,3$, the cone $m\ge4,\nu\ge m-1$, and the cone $m\ge5,3\le\nu\le m-2$
  have strict global signs;
* for $(c,d)$, $\nu\ge4$ and the line $\nu=3$ have separate sign certificates;
* for $(c,c)$, small $m=1,2$, the explicit positive $m=3$ factorization, and $m\ge4$ finish the
  proof.

For $(d,c)$, position three of the raw word is labelled $d$, hence $H_{n-3}G(d)$ is an actual
original row. With the top-row first distance sum zero, Newton's identity makes it equivalent to a
third power sum $p_3=0$. Companion traces then give the new quartic cofactor. Its core with the old
cubic core has gcd one and eliminant of degree $156$. The positive prefactor cannot vanish for
$m\ge1$, while $F_8,F_{18},G_{98}$ have no positive integer zero by exact shifted-sign and residue
certificates. Thus their intersection is empty in characteristic zero.

This closes every arbitrary-$m$ allocation without asserting that the old $(d,c)$ two-equation
resultant itself is always nonzero. Independent 720- and 5040-permutation Sylvester determinants,
a separate Sage/FLINT eliminant, 280 expanded raw F/U polynomials, 140 original Hasse rows, and
both predecessor certificate comparisons validate the derivation. The scope remains the exact
separated root face, not collisions, infinity, universal IA, or Casas–Alvero.
