---
id: fam/incidence-equal-quadratic-block
title: "Equally repeated quadratic residual block: all nine arbitrary-m allocations excluded"
kind: family
status: excluded
tags: [component-incidence, quadratic-block, resolvent, nine-allocations]
characteristic: 0
rel:
  - [part_of, fam/word-universe]
  - [settled_by, res/equal-quadratic-remaining-four]
  - [distinct_from, fam/incidence-residual-12-n3, "This family has an equally powered monic quadratic R^m, not a residual spectrum with exact multiplicities one and two."]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# Equal quadratic residual blocks

For $m\ge1$, $\nu\ge3$, take
$$G=X^2(X-d)(X-c)^\nu R^m,\qquad n=\nu+3+2m,$$
with monic quadratic $R$ and exact separated centres. Impose $H_3G(0)=H_{\nu+1}G(c)=0$, then allocate
the two highest original orders independently to $0,d,c$.

When $m=1$, all nine allocations were excluded first by explicit resultants. For arbitrary $m$,
the five allocations $(0,d),(0,c),(d,0),(d,d),(c,0)$ were settled by shifted coefficient sign
certificates. The remaining $(0,0),(c,d),(c,c)$ now have complete nonnegative-orthant sign
partitions, and $(d,c)$ is excluded by the additional original $H_{n-3}G(d)$ row and a coprime-core
eliminant. Thus all nine allocations in the exact separated root face are excluded in
characteristic zero, for every $m\ge1$ and $\nu\ge3$.

The $(d,c)$ argument does **not** claim that its older two-equation resultant is always nonzero;
the third actual raw-word row is essential. Centre collisions, residual/centre collisions, and
projective infinity remain outside this face. Repeated, nonsplit, nonreal, and discriminant-zero
residual factors are included.
