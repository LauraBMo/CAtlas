---
id: res/ca35-211-audit
title: "CA35 residual 2+1+1: 2,976 canonical systems certified"
kind: result
status: proved
tags: [degree-35, 2-1-1, shared-rungs, redundant-audit]
degree: 35
rel: []
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# The 2+1+1 shared-rung class

For all 496 supports of the residual list and all **six** root-relabelling classes of shape
$2+1+1$, the system is impossible: 2,976 canonical systems, equivalently 17,856 labelled
surjections. Each row is a rank-free $5\times5$ minor certificate — a resultant in $y$ and a gcd in
$z$ modulo a prime, transported to exact $\mathbb Z$ coprimality by degree preservation — with
per-record SHA-256 signatures and a signed coverage summary.

**Status relative to [[res/ca35-five-term]]:** redundant. The completed five-term map already covers
these supports; this is an independent second certification of a sub-class, useful as a
cross-check. Its own "493 remaining" of the $1+1+1+1$ shape is a statement about *that* audit's
coverage, not about what is mathematically open.

The independent full rerun of all 2,976 rows never completed: `verify-all-2976.jsonl` died with
`FileNotFoundError` because `verify_211.py` does not create its output directory, and it was not
relaunched. The certificates are accepted judgement, not a reproduced audit.
