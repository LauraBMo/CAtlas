---
id: res/n35-3-plus-1-reduction
title: "Degree 35: exact reduction of the 3+1 witness collision class"
kind: result
status: proved
tags: [degree-35, witness-shape, collision, reduction]
degree: 35
rel:
  - [uses, res/n35-two-witness]
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# The 3+1 class

With $E=\{e_1<e_2<e_3<e_4\}\subseteq\{1,\dots,33\}$ and four informative rungs, the **3+1** witness
shape (three rungs on one root, one on another) is reduced to an explicit system after coefficient
elimination, with every exceptional case handled.

This is the bridge between the two-witness theorem (`res/n35-two-witness`) and the 2+1+1 certificate
(`res/ca35-211-audit`): 3+1 is the shape where one root serves a *triple* of rungs, which
`res/two-root-rigidity` says must be an initial segment.
