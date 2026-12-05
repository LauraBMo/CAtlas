---
id: meth/homotopy-continuation
title: "Homotopy continuation / numerical algebraic geometry — bounded evidence only"
kind: method
status: untested
tags: [numerical, homotopy, hc, evidence-only]
rel:
  - [blocked_by, res/numerical-is-not-a-theorem]
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Homotopy continuation

The intended role: for a fixed degree and multiplicity pattern, the CA locus is a variety; a
numerical irreducible decomposition would say where solutions are, and then exact certification
would follow per component. A `HomotopyContinuation.jl` server package was written
(`results/ca20-hc-server/`) but **was never run**, and `results/ca20-hc-server.tar.gz` is the only
trace.

What the project actually has from numeric work is scaled-down evidence: certified Sylvester
degree bounds, modular point searches, and scoped numerical scans (an audit, an audit).
A numerically empty locus is evidence, never a theorem; a numerical near-miss is not a witness.

**Verdict.** Untested as a method for CA. It is listed in [[plan/attack-plan]] as a place to spend
effort only with an exact-certification path attached (e.g. HC → rational univariate
representation → good-prime certificate of the resulting integer).
