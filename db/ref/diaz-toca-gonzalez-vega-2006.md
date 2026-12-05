---
id: ref/diaz-toca-gonzalez-vega-2006
title: "Díaz-Toca–González-Vega 2006: the Maple/Gröbner approach"
kind: reference
status: snippet-only
tags: [groebner, maple, computational, degree-strata]
rel:
  - [uses, meth/self-contained-elimination]
refs: []
url: "https://zbmath.org/?q=ti%3ACasas-Alvero"
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Analysing the conjecture with Maple

G. M. Díaz-Toca, L. González-Vega, *On analyzing a conjecture about univariate polynomials and their
roots by using Maple*, Maple Conference 2006, Maplesoft, Waterloo (2006), 81–98.

The earliest computational approach to CA: encode the shared-factor conditions as a polynomial system
and run Gröbner elimination. Castryck–Laterveer–Ounaïes credit it and improve on it; the improvement
is what makes degree 12 feasible ("90 GB of RAM, three weeks per scenario").

Relation to this database: it is the ancestor of `meth/self-contained-elimination`. The project's
departure from it is architectural — one chart at a time with a *single integer* certificate, instead
of one global ideal.

**Provenance.** Citation from the reference lists of arXiv:1208.5404 and arXiv:2608.14726
(2026-12-02). Not read.
