---
id: res/n20-seven-root-strata
title: "Degree 20: seven-root and six-monomial strata, plus a modular lift obstruction"
kind: result
status: proved
tags: [degree-20, seven-roots, six-monomial, centroid, modular]
degree: 20
rel:
  - [uses, res/n20-six-root]
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Seven roots, six monomials, and one lift obstruction

Four degree-20 results that are *not* covered by the six-root theorem:

* **Seven-root centroid stratum**: exact exclusion of one seven-root configuration —
 one of the few seven-root points settled, and the reason the seven-root frontier is described as
 "open but finite" rather than "untouched" (cf. `res/n20-root-geometry` for the polygon families).
* **Three-repeated-top-witness branch**: fixed degree, fixed root count, exact.
* **Six-monomial supports, p-adic route**: exact exclusions for a class of six-term
 supports. The report is explicit that the full six-monomial problem is **not** solved.
* **A modular six-root example and its local lift obstruction**: an exact modular
 configuration whose lift to characteristic zero is obstructed — the cleanest illustration of why a
 modular point is not a counterexample, and of what an actual lift obstruction looks like.

The lift obstruction is the most reusable item: it is a template for "the modular point exists but
cannot be lifted", which is exactly the failure mode the project warns about in
`res/numerical-is-not-a-theorem`.
