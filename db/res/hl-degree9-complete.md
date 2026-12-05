---
id: res/hl-degree9-complete
title: "Degree 9 of the restricted Hypothesis-L search: complete"
kind: result
status: proved
tags: [proved, degree-9, exhaustive, hypothesis-l]
degree: 9
rel:
  - [part_of, q/hypothesis-l]
  - [uses, res/hl-restricted-nonvanishing]
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Degree 9, complete

For all **4,140 cached root-label-permutation representatives** in degree $n=9$, the declared-degree
restricted projective resultant is a nonzero integer. Equivalently: at degree 9 the restricted
Hypothesis-L statement holds for every word — exhaustively, not family by family.

Companion results in the same run:

* **binary associated-prime certificates**: actual restricted-resultant nonvanishing
 for every degree-9 word in the 966 symmetry representatives with exactly three distinct labels,
 proved by associated-prime certificates rather than by evaluation;
* a **HomotopyContinuation package** for degree 9: runnable artifacts and locally
 executed Python/Sage checks. Note the README's own disclaimer — no Julia or server computation was
 run, and it is a verification aid, not evidence.

This is the only *complete degree* in the restricted search, and the reason degree 9 is used as the
regression bed: any new universal criterion must reproduce these 4,140 nonzero resultants.
