---
id: res/witness-structure
title: "Witness structure: irredundancy, the p2 dichotomy, and escalation"
kind: result
status: proved
tags: [proved, witnesses, audit, rungs, dichotomy]
rel:
  - [uses, res/tower-identity-bank]
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# What a proof of CA can and cannot use

Three general theorems, plus a falsification battery:

* **Theorem I (irredundancy).** Every proper subset of the CA conditions is satisfiable. So no proof
 may drop a rung, and any argument of the form "by induction it suffices to check $k\le K$" is
 false.
* **Theorem II.** The top two rungs share a server iff $p_2(f)=0$, with a hard real/complex
 dichotomy — the second rung is not independent of the first, but only on a codimension-one locus.
* **Theorem III (escalation).** Consecutive served indices force the multiplicities into the ladder
 polynomial; one root serves the top $J$ rungs iff $p_2=\dots=p_J=0$.

The report also corrects an artefact from an earlier run and states the residual gap precisely.
Verifier: 27 checks, 0 failures, exact over $\mathbb Q$, $\mathbb Z[\sqrt\cdot]$, $\mathbb Q(\zeta_3)$ —
no floating point decides a check.
