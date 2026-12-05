---
id: res/rung-falsifiers
title: "Universal rung falsifiers: x^m(x^(n−m) − 1) omits any prescribed condition"
kind: result
status: proved
tags: [proved, all-n, falsifiers, non-redundancy]
rel:
  - [uses, res/witness-structure]
  - [distinct_from, res/rung-34-model, "the degree-35 model is a single polynomial failing exactly rung 34; this is a two-parameter family failing any one chosen rung, with the other rungs genuinely satisfied. Different objects, different purpose."]
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Falsifier family

**Theorem 1.** For $1\le m<n$, $N=n-m$, the family $F_{n,m}=x^m(x^N-1)=x^n-x^m$ has explicitly
computable derivative gcds, and by choosing $m$ one makes **any prescribed condition** fail while the
others hold.

Consequence: no rung is redundant, and any proposed induction or cross-rung compatibility theorem
must use the *simultaneous* satisfaction of all rungs — a universal certificate cannot be assembled
rung by rung. This is the constructive counterpart of Theorem I in `res/witness-structure`.
