---
id: fam/incidence-h6-two-cubic
title: "h=6 omitted slot: the exact two-cubic orbit family"
kind: family
status: excluded
tags: [h6, two-cubic, algebraic-weights, unequal-weights]
characteristic: 0
rel:
  - [part_of, fam/incidence-h6-open-moment-target]
  - [settled_by, res/h6-two-cubic-moment-family]
  - [distinct_from, fam/incidence-h6-even-repeated-pairs, "The two-cubic family can have independent pair multiplicities ell,v and a collision weight v, rather than common even weights B,m."]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Two cubic envelopes with independent positive weights

For every positive integers $\ell,v$, put $c=(v/\ell)^{1/3}$ and retain the collision node with
multiplicity $b=v$. The five noncollision nodes are roots of
$$f=((t-1)^3-c^3)(t^2-3t+3),$$
with weights $\ell$ on the first cubic's three roots and $v$ on the second quadratic's two roots.
They have one real node $r=1+c$ and two nonreal conjugate pairs, all distinct and avoiding $0,1$.

This complete local moment/node family has $E\le\binom M6$, strict unless $\ell=v=1$, so no original
higher-row $E=\binom N6>\binom M6$ configuration can have this exact real algebraic form. The
construction allows unequal pair multiplicities and unequal noncollision weights, but it does not
cover arbitrary weights or the Hasse gap.
