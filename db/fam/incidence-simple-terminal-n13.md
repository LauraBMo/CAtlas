---
id: fam/incidence-simple-terminal-n13
title: "Residual degree thirteen full top run: all fourteen orders, arbitrary centre multiplicities"
kind: family
status: excluded
tags: [component-incidence, residual-degree-13, simple-terminal, full-top-run]
characteristic: 0
rel:
  - [part_of, fam/word-universe]
  - [settled_by, res/n13-simple-terminal-resultant]
  - [distinct_from, fam/incidence-simple-terminal-n12, "The full N=13 sequence has fourteen top equations; N=12 has thirteen. The literal shorter thirteen-row system at N=13 is not settled by this family."]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# The corrected exact $N=13$ full top run

Let $a\ge2$, $b\ge1$, and let $R$ be monic of degree $13$. In the exact-open pattern
$$G=X^a(X-z)^b(X-c)R(X),\qquad n=a+b+14,$$
with $0,z,c$ distinct and $R(0)R(z)R(c)\ne0$, assign **fourteen** orders
$$n-1,n-2,\ldots,n-14$$
to $z$ and order $2$ to the simple terminal $c$.

This configuration is impossible in characteristic zero for every stated integer $a,b$, with
repeated and nonreal residuals allowed. All fourteen orders exceed the automatic multiplicity-$b$
rows, including $n-14=a+b>b$. The proof applies on actual associated residue fields, including
embedded nonreduced structure.

**Shorter assignment caveat:** the literal thirteen-row list $n-1,\ldots,n-13$ remains open. It
determines $q_1,\ldots,q_{13}$ but does not force the next error coefficient $q_{14}$ to vanish.
With [[fam/incidence-simple-terminal-n14]] now closed, the next full-top degree is $N=15$; no all-$N$ induction or general Casas–Alvero statement follows.
