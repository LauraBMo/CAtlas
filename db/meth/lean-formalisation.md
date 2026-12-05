---
id: meth/lean-formalisation
title: "Lean/Mathlib: kernel-checked core, not a full CA proof"
kind: method
status: limited
tags: [lean, mathlib, formalisation]
rel:
  - [uses, ref/formal-conjectures]
  - [uses, res/lean-core]
refs: [ref/formal-conjectures]
links:
  - title: "Formal Conjectures: CasasAlvero.lean"
    url: "https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CasasAlvero.lean"
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Lean formalisation

`results/r-le-4-proof/formal-core/verify.sh` compiles with no `sorry` and standard axioms only. It
covers the **core and the small-root cases** of the $R\le4$ theorem — not the full argument, and
certainly not CA.

The upstream statement to target is [[ref/formal-conjectures]] (`HasCasasAlveroProp`,
`casas_alvero_conjecture` tagged `research open`). A realistic contribution is a checked statement
of one stratum theorem (e.g. "degree-20 CA with exactly six distinct roots is a pure power") with
the elimination certificates as hypotheses, not a re-derivation of the computations.
