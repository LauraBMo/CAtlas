---
id: fam/word-binary-degree13
title: "Every reduced binary recurrence word of degree 13"
kind: family
status: excluded
tags: [words, binary, degree-13, finite-enumeration, ph-ia]
characteristic: 0
rel:
  - [part_of, fam/word-universe]
  - [settled_by, res/finite-binary-tail-classes]
  - [distinct_from, fam/word-degree20-two-singleton-slots, "The degree-13 class is the full reduced binary list; the degree-20 class is only a 306-word support-two subclass."]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# Exhaustive reduced binary degree-$13$ class

This is every length-$12$ word over $\{0,1,2\}$ ending in dummy zero for which labels $1$ and $2$ both
occur among the first eleven positions. Inclusion-exclusion gives
$$3^{11}-2\cdot2^{11}+1=173052$$
words, with no further lexicographic or support normalization.

Each word has a nonzero complete declared $(U_{10},U_{11})$ resultant certified by a word-specific
good prime. Therefore PH and IA hold throughout this finite class in characteristic zero. There is
no induction to degree $14$, no higher-arity claim, and no common prime asserted for all words.
