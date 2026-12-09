---
id: fam/near-miss-row3
title: "x^d − Ax^(d−2) + (A−1)x^(d−3): only the third condition fails"
kind: family
status: near-miss
tags: [all-n, near-miss, row-three, real-rooted, hanken]
degree: 7
characteristic: 0
rel:
  - [part_of, q/casas-alvero]
  - [settled_by, res/near-miss-row3]
  - [distinct_from, fam/near-miss-x1-34, "both fail one condition, but this one fails the THIRD condition for every d with a real-rooted polynomial, while that one fails the TOP condition in degree 35; the surviving conditions differ"]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# $x^{d-3}(x-1)\bigl(x^2+x-\tfrac{d(d-1)-2}{2}\bigr)=x^d-Ax^{d-2}+(A-1)x^{d-3}$

with $A=d(d-1)/2$. Real-rooted, not a pure power, and for $d=4,5,6$ its index pattern is

$$(1,1,0),\qquad(1,1,0,1),\qquad(1,1,0,1,2),$$

i.e. **exactly one condition fails, always the third**, for every $d\ge4$.

This is the sharpest tightness statement in the corpus: every single-slot relaxation of the CA
hypothesis is realised off the line (the one-nonzero-resultant families fail any chosen slot), and
this family fails a *middle* slot while keeping the whole tail nonzero. Together they say the
hypothesis is exactly one condition away from satisfiable at every degree, and that the third row is
the pivot for every route considered so far.

The same polynomial appeared independently in two swarms, once as this factorisation and once as
$x^d-Ax^{d-2}+(A-1)x^{d-3}$ with rank pattern $(0,1,3,3,\dots)$; the two computations agree
entry for entry.
