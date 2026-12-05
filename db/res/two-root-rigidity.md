---
id: res/two-root-rigidity
title: "Two-root rigidity: a saturated initial witness block kills every later local rung"
kind: result
status: proved
tags: [proved, all-n, two-roots, rigidity, hermite]
rel:
  - [uses, res/tower-identity-bank]
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Two-root rigidity

For distinct roots $a,b$ of multiplicities $m,\mu$ and $s=d-m-\mu$, a two-point Hermite identity gives

$$E_1(a)=\cdots=E_s(a)=0\ \Longrightarrow\ E_r(a)=(-1)^sA_r(a-b)^r\neq0\quad(s+1\le r\le d-m),$$

with $A_r$ an explicit positive-integer binomial sum. So a saturated initial witness block cuts off
**all** later local rungs at that root — not merely the next one.

Also proved there: a full-tail formula, power compatibility between maximally multiple roots, the
regular-polygon obstruction, and the sign-correct all-$j$ generalisation of the earlier simple-root
identity. Holds for every degree and every multiplicity pattern; no enumeration.

This is the strongest general "one root cannot serve too much" statement in the project, and it is why
`res/n20-six-root`-style certificates can be finite: each root's service is an initial segment.
