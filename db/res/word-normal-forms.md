---
id: res/word-normal-forms
title: "Word normal forms: carry-free forms, label-face cocycle, factor-adding obstruction"
kind: result
status: proved
tags: [proved, words, normal-forms, cocycle, obstruction]
rel:
  - [uses, res/witness-free-cover]
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Normal forms for words

* **Carry-free word normal forms**: a correct carry-free normal form for every word,
 plus an **exact arithmetic obstruction** — the obstruction that says a purely arithmetic
 normal-form argument cannot prove nonvanishing. The report is explicit that no general
 nonvanishing follows.
* **Label-face cocycle and finite minimal-contact strata**: a characteristic-free
 collision/deletion law for the reduced systems, and finiteness of the minimal-contact strata.
* **Support strata and label degeneration**: exact Vieta transport between a support
 stratum and its degenerate label configurations.
* **Factor-adding residual normal form**: the residual normal form when a factor is
 added, plus the terminal-run multiplicity obstruction — an independent necessary condition.

The carry is the detail that breaks naive inductions on the word: coefficients at rung $d$ depend on
*all* earlier $b_h$, so "add a label" changes every row. The cocycle in `m5` is the exact bookkeeping
for that.
