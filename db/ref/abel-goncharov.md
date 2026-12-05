---
id: ref/abel-goncharov
title: "Yakubovich 2015: Abel–Goncharov polynomials, the unit-circle reduction, real-root bounds"
kind: reference
status: partial
tags: [abel, interpolation, moments]
rel:
  - [uses, meth/abel-vieta]
refs: []
url: "https://arxiv.org/abs/1504.00274"
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Towards the Casas-Alvero conjecture

S. Yakubovich, *Towards the Casas-Alvero conjecture*, arXiv:1504.00274 (v2, Aug 2015).

Verified from the abstract (2026-12-02): a determinantal representation of the Abel–Goncharov
interpolation polynomials, new Sz.-Nagy-type identities for complex roots, and a generalisation of
Schoenberg's conjectured analogue of Rolle's theorem.

The CA-specific statements, from the HTML version's propositions:

* **Prop. 4** — CA holds iff it holds for common roots lying on the **unit circle**. A reduction of
 exactly the kind `fam/real-rooted` and the equicircular barrier (`res/hl-restricted-barriers`) live
 next to.
* **Props. 1–3** — bounds on where a nontrivial CA polynomial can have its roots; in particular a
 possible non-trivial CA polynomial with **only real zeros has at least 5 distinct roots**.

That last line is a literature source for the "at least five distinct roots" bound the project quotes
for the real-rooted case, and it is why `res/n20-five-root` is interesting rather than routine: degree
20 with five roots sits exactly at the literature boundary.

Cited by an audit for the Abel–Goncharov determinant, and the ancestor of the Abel–Vieta
moment calculus in [[meth/abel-vieta]].

**Provenance.** Title/identifier from the project's own reports; not read here.
