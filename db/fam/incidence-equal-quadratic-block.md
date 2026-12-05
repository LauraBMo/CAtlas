---
id: fam/incidence-equal-quadratic-block
title: "Equally repeated quadratic residual block: complete N=2 table and five general allocations"
kind: family
status: partial
tags: [component-incidence, quadratic-block, resolvent, nine-allocations]
characteristic: 0
rel:
  - [part_of, fam/word-universe]
  - [settled_by, res/quadratic-equal-block-resultants]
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

When $m=1$, all nine allocations are excluded in characteristic zero. For general equal blocks,
$(0,d),(0,c),(d,0),(d,d),(c,0)$ are excluded, while $(0,0),(d,c),(c,d),(c,c)$ retain explicit
nonzero-resultant gates. Hence the family is deliberately `partial`, not universally closed.
