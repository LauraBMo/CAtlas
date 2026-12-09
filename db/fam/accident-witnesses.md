---
id: fam/accident-witnesses
title: "Small witnesses that the index pattern is not combinatorial"
kind: family
status: survey
tags: [small-degree, pattern, accident, unimodal, witnesses]
characteristic: 0
rel:
  - [part_of, q/casas-alvero]
  - [settled_by, res/delta-pattern-baseline]
support: text
created: 2026-12-05
updated: 2026-12-09
---

# Accidents: the index pattern ignores multiplicity bookkeeping

The baseline $b(\lambda)$ of [[res/delta-pattern-baseline]] is only the generic value; accidents can
raise $\delta$ above it. These are the small exact witnesses:

| $f$ | index pattern | what it refutes |
|---|---|---|
| $x^4-2x^3+x=x(x-1)(x^2-x-1)$ | $(0,2,0)$ | unit jumps, interior propagation |
| $x^5-5x^3+4x=x(x\pm1)(x\pm2)$ | $(1,0,1,0)$ | unimodality of the pattern |
| $x^{d-3}(x-1)(x^2+x-\frac{d(d-1)-2}{2})$ | $(1,1,0,\dots)$ | no condition is redundant |
| partition $(3,1,1)$ at $d=5$, roots $(0,0,0,1,2)$ vs $(1,1,1,0,2)$ | $(0,1,1,2)$ vs $(1,0,1,2)$ | pattern is **not** determined by the multiplicity partition |

All verified by direct gcd computation. The last row is the important one for any argument routed
through multiplicities: the pattern is not a function of the partition once there are three or more
distinct roots.

A caution learned the hard way: computing with arithmetically symmetric roots manufactures spurious
accidents. With the consecutive integers $0,\dots,6$ the squarefree degree-7 partition gives
$(1,0,1,0,1,0)$ instead of the baseline $(0,\dots,0)$.
