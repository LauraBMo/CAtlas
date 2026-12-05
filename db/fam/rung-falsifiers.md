---
id: fam/rung-falsifiers
title: "The family x^m(x^(n−m) − 1): any one rung can fail alone"
kind: family
status: near-miss
tags: [all-n, near-miss, falsifiers, binomial]
characteristic: 0
rel:
  - [part_of, q/casas-alvero]
  - [settled_by, res/rung-falsifiers]
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# $x^m(x^{n-m}-1)$

A two-parameter family of *near-misses*: for each $m$ it satisfies the CA conditions except at a
computable set of rungs, and by varying $m$ the failing rung can be placed anywhere. It is the
cleanest illustration that the CA hypothesis is a conjunction with no redundancy.

It has exactly two terms, so it sits inside the scope of `fam/support-3-term` — and it is *not* a
counterexample there, because it fails the rung it was built to fail. That is the whole point: a
two-term polynomial can satisfy all but one rung, which is why the trinomial theorem needs the
conjunction and not a single rung.
