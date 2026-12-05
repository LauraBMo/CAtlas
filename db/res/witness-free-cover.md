---
id: res/witness-free-cover
title: "A finite free witness cover and a smaller square resultant for every CA word"
kind: result
status: proved
tags: [proved, all-words, cover, resultant, reduction]
rel:
  - [part_of, q/universal-ia]
  - [uses, res/tower-identity-bank]
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Witness-free cover

For every word (repetitions allowed) over every field, the CA system is covered by a finite free
witness cover: the increasing-degree word ideal
$I_a=(G_{a_1,1},\dots,G_{a_m,m})$ with $A_a=S/I_a$, a coefficient identity, and the classical Vieta
cover. The upshot is a **smaller square resultant** than the naive one, valid with no multiplicity
case split.

This is the cleanest statement in the project of *why* the word model is the right size: the cover is
free and finite, so the rank bookkeeping (length $(n-2)!$, rank $k!$) is exact rather than generic.

Uses: it is the input to `res/scenario-cones` and a sibling of the Massey/Macaulay machinery in
`meth/macaulay-minor`.
