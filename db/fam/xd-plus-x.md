---
id: fam/xd-plus-x
title: "x^d + x: every condition but the first, by a simple root"
kind: family
status: near-miss
tags: [all-n, near-miss, incidence, simple-roots, hanken]
characteristic: 0
rel:
  - [part_of, q/casas-alvero]
  - [settled_by, res/delta-pattern-baseline]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# $x^d+x$

For every $d\ge3$:

$$R_1=(-1)^{d-1}d^d\neq0,\qquad R_i=0\ \text{for every } i\ge2,$$

and the index pattern is $(1,\dots,1,0)$. The mechanism is that $f^{(i)}=\frac{d!}{(d-i)!}x^{d-i}$
for $i\ge2$, so the *simple* root $0$ is shared with every higher derivative while $f$ stays
squarefree.

Two things it settles. First, it is the simplest witness for the maximal off-line vanishing pattern —
one parameter value, no tuning. Second, it makes the geometric point sharply: $\operatorname{Res}(f,f^{(i)})=0$
is a two-vector incidence $F_m(r)\wedge F_m^{(i)}(r)=0$, not an order-$(i+1)$ tangency, and every
$F_m$ is already a rational normal curve, so no rational-normality argument can separate the target
locus from off-line points.

Distinct from `fam/rung-falsifiers`: $x^m(x^{d-m}-1)$ has two terms and a computable failing set;
$x^d+x$ also has two terms but fails only the *first* condition, and it does so through a simple root
rather than through a multiple one.
