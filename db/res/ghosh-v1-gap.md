---
id: res/ghosh-v1-gap
title: "Ghosh v1 does not prove CA: the (19)→(20) step fails, with an n=3 counterexample"
kind: result
status: obstruction
tags: [ghosh, audit, v1, homological-injection, obstruction]
rel:
  - [uses, res/ghosh-audit]
refs: [ref/ghosh-2025-conditional]
links:
  - title: "arXiv 2501.09272"
    url: "https://arxiv.org/abs/2501.09272"
support: text
created: 2026-12-02
updated: 2026-12-02
---

# The v1 gap

A precise finding about the **v1** argument: it does not prove the general conjecture, and the error
is in the passage from v1 (19) to (20), not in the scalar section before it.

The audit gives both a general commutative-algebra formula and v1's own $n=3$, identity-word data as a
counterexample to the asserted homological injection. That data refutes the *injection*, not CA — the
distinction matters and is the reason this card is separate from `res/ghosh-audit`.

The same report notes that the v3 source is explicitly conditional (its Theorem A assumes
Hypothesis L) and replaces the v1 low-degree section by an exact sequence involving the lower-degree
$H_1$. So the history is: v1 broken here, v2 attempted a repair, v3 made the hypothesis explicit.
