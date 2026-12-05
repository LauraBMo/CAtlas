---
id: ref/formal-conjectures
title: "Formal Conjectures: the Lean statement of CA is marked research open"
kind: reference
status: read
tags: [lean, formalisation, statement]
rel:
  - [uses, meth/lean-formalisation]
refs: []
url: "https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CasasAlvero.lean"
support: text
created: 2026-12-02
updated: 2026-12-02
---

# FormalConjectures/Paper/CasasAlvero.lean

`google-deepmind/formal-conjectures`, file `FormalConjectures/Paper/CasasAlvero.lean`, read
2026-12-02. It defines

* `HasCasasAlveroProp P:= ∀ i < P.natDegree, ¬ IsCoprime P (P.hasseDeriv i)`;
* `HasCasasAlveroPropᵣ` (a shared *root* rather than a shared factor) and proves the two
 equivalent over an algebraically closed field;
* `casas_alvero_conjecture`, tagged `@[category research open, AMS 12]`, `sorry`;
* `casas_alvero.prime_power` and `casas_alvero.double_prime_power`, tagged solved, `sorry`;
* `casas_alvero.positive_char_counterexample`, solved, with a formal proof contributed by
 AlphaProof.

Two things to note. First, the file's docstring still says "The conjecture is now claimed to be
proven in this paper: Proof of the Casas-Alvero conjecture: Soham Ghosh" — that is the stale v1/v2
claim; the status tag says **open**, which is the correct reading (see [[ref/ghosh-2025-conditional]]).
Second, this file is the natural upstream for any statement we formalise: our
[[res/lean-core]] covers only the core and small-root cases.

**Provenance.** Fetched and read in full on 2026-12-02.
