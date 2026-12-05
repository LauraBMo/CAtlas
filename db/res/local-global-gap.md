---
id: res/local-global-gap
title: "Minimal generators and the local–global gap: what the almost-witness must give"
kind: result
status: obstruction
tags: [obstruction, local-global, macaulay, minimal-generators]
rel:
  - [uses, res/almost-witness]
refs: [ref/ghosh-2025-conditional]
support: text
created: 2026-12-02
updated: 2026-12-02
---

# The local–global gap

An independent audit of Ghosh's Proposition `localglobal` and Theorem `minimalnumber` (all polynomial
calculations self-contained; statements attributed to "Theorem A" are explicitly conditional on the
height input).

Outcome: the global condition $\mu=n$ has a transparent triangular-ideal and Macaulay-kernel
formulation, and the almost-CA witness asserted in `restatedtheorem` is **stronger than needed** —
the ideal non-membership is what a proof actually requires, and it yields the integer-minor
certificate. A square Macaulay resultant then gives the formulation the project can compute.

Value for us: it converts the analytic side of the literature into the same "one integer is nonzero"
shape as `q/universal-ia`, and it says the extra structure in the published statement is not the
obstacle.
