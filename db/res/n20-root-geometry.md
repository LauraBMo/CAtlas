---
id: res/n20-root-geometry
title: "Degree 20: root-geometry exclusions (polygons, symmetry, flat centroid, local rigidity)"
kind: result
status: proved
tags: [degree-20, root-geometry, exclusions, scoped]
degree: 20
rel:
  - [uses, res/n20-six-root]
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Degree 20: configuration exclusions

Exact exclusions that were established *by configuration* rather than by chart count. Each is a
theorem about the listed family; none is a CA20 claim.

- unions of regular root polygons
- every flat simple-centroid pattern in degree 20 (exact over $\mathbb Q[b,c,d]$)
- two low-$R$ strata, independently reproduced
- the class reached from the numerical basin, complete exclusion
- six-root multisets with a nonidentity affine symmetry
- all sufficiently small deformations of the exact degree-20 near-miss

Two of these deserve emphasis. The **affine-symmetric** exclusion is the only place where a symmetry
class (not a multiplicity pattern) is the organising principle. The **local rigidity** statement is
the only place where a *neighbourhood* of a near-miss is excluded — it says the sharp model's failure
is isolated, so no counterexample can be found by perturbing it.

All six sit inside `res/n20-six-root` or next to it; the chart-count proof covers most of the same
ground, and these are the independent routes.
