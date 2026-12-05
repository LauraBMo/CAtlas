---
id: ref/ipitchford-eight-term
title: "Anonymous 2026 (candidate): degree-20 CA needs eight centred monomials (Zenodo/GitHub)"
kind: reference
status: snippet-only
tags: [unrefereed, candidate, degree-20, sparsity]
rel:
  - [uses, meth/self-contained-elimination]
refs: []
url: "https://github.com/ipitchford/casas-alvero-eight-term"
support: text
created: 2026-12-02
updated: 2026-12-02
---

# `ipitchford/casas-alvero-eight-term`

Repository `ipitchford/casas-alvero-eight-term`, README and record read 2026-12-02. Version
`0.1.0-candidate`, prepared **24 September 2026**, author listed as **Anonymous**, exact-version DOI
**10.5281/zenodo.22943640**.

Claim: a nontrivial characteristic-zero CA polynomial of degree 20 has **at least eight** nonzero
monomials after centring at the root of its nineteenth derivative, counting the leading term. The
README states that fourteen exact seven-term supports and nineteen compatible characteristic-17 seed
cases are excluded "in addition to the complete earlier lower-term proof", and that the work is a
public unrefereed candidate with internal audits — **not** external refereeing, formal certification
or priority clearance, and not a solution of degree 20.

**Why it is in this database.** If correct it is stronger than this project's degree-20 result
(`fam/n20-support-5-term`: at most five ordinary monomials). The implication is immediate: a
polynomial with $\le5$ ordinary terms has $\le5$ centred terms, so "≥8 centred" excludes it. It does
not contradict anything here. The honest status: our $\le5$ result is checked by exact verifiers in
this project; the $\le7$-centred claim is an anonymous unrefereed computation that we have not
verified.

**What to do about it.** Re-run their certificates against `meth/self-contained-elimination`, or
ignore the claim and keep quoting our own result with its scope. Do not cite it as established.
