---
id: fam/n24-five-roots
title: "Degree 24, at most five distinct roots"
kind: family
status: excluded
tags: [n24, multiplicity]
degree: 24
characteristic: 0
rel:
  - [part_of, strat/n24]
  - [settled_by, res/n24-five-roots]
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Degree 24, ≤5 roots

No non-pure CA polynomial of degree 24 has at most five distinct roots.

**Scope.** Exactly the root-count axis: it says nothing about six or seven roots, and nothing about
degree 20 or 35. The degree-20 analogue is `fam/n20-five-distinct-roots`.

**Why it is not implied by the multiplicity-spread theorem.** A root of multiplicity $\ge n-4=20$
would be excluded by `res/r-le-4`, but five distinct roots in degree 24 allows spreads far larger than
4 — e.g. $(5,5,5,5,4)$ — so this needs its own argument.
