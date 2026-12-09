---
id: fam/incidence-simple-terminal-n12
title: "Residual degree twelve full top run: all thirteen orders, arbitrary centre multiplicities"
kind: family
status: excluded
tags: [component-incidence, residual-degree-12, simple-terminal, full-top-run]
characteristic: 0
rel:
  - [part_of, fam/word-universe]
  - [settled_by, res/n12-simple-terminal-resultant]
  - [distinct_from, fam/incidence-simple-terminal-n11-full-top, "The full N=12 sequence has thirteen top equations; N=11 has twelve. The literal shorter twelve-row system at N=12 is not settled by this family."]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# The corrected exact $N=12$ full top run

Let $a\ge2$, $b\ge1$, and let $R$ be monic of degree $12$. In the exact-open pattern
$$G=X^a(X-z)^b(X-c)R(X),\qquad n=a+b+13,$$
with $0,z,c$ distinct and $R(0)R(z)R(c)\ne0$, assign **thirteen** orders
$$n-1,n-2,\ldots,n-13$$
to $z$ and order $2$ to the simple terminal $c$.

This configuration is impossible in characteristic zero for every stated integer $a,b$, with
repeated and nonreal residuals allowed. All thirteen orders exceed the automatic multiplicity-$b$
rows, including the lowest $n-13=a+b>b$. The proof applies on actual associated residue fields,
including embedded nonreduced structure.

**Shorter assignment caveat:** the literal twelve-row list $n-1,\ldots,n-12$ remains open. It
determines $q_1,\ldots,q_{12}$ but does not imply the next error coefficient $q_{13}$ vanishes.
With [[fam/incidence-simple-terminal-n13]] and [[fam/incidence-simple-terminal-n14]] now closed,
the next full-top degree is $N=15$; no all-$N$ induction or general Casas–Alvero statement follows.
