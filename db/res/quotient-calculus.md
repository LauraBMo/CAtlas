---
id: res/quotient-calculus
title: "Quotient calculus of the tower: add/delete a root, fixed-shape rigidity"
kind: result
status: proved
tags: [proved, tower, induction, rigidity, calculus]
rel:
  - [uses, res/tower-identity-bank]
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Quotient calculus

A calculus for the tower under the two operations *delete a root* / *add a root* (Thm 1), with two
structural consequences (Thm 2 sharpened witness range; Thm 3 top-root decomposition with the
$m$-degree theorem), an explicit closed form for every witness condition in the flat pattern (Thm 6),
and two rigidity theorems:

* **Thm 4** — a fixed shape admits at most $R\cdot L$ degrees;
* **Thm 5** — as $n\to\infty$ every witness of the critical rung merges into the top root.

Also **Cor. 1.2**: the CA conditions are *not* hereditary under root deletion, with an explicit
counterexample. This is the precise reason a naive induction on $n$ cannot work, and it is why the
project's induction attempts (`res/mobius-transport-failure`, `res/gcd-defect-identity`) all narrow
to a transport statement rather than to "delete a root and recurse".

Verifier: sympy, 8 check groups, all PASS.
