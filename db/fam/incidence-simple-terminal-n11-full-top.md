---
id: fam/incidence-simple-terminal-n11-full-top
title: "Residual degree eleven full top run: all twelve orders, arbitrary centre multiplicities"
kind: family
status: excluded
tags: [component-incidence, residual-degree-11, simple-terminal, full-top-run]
characteristic: 0
rel:
  - [part_of, fam/word-universe]
  - [settled_by, res/n11-simple-terminal-resultant]
  - [distinct_from, fam/incidence-simple-terminal-n10, "The full N=11 sequence has twelve top equations; N=10 has eleven. The literal shorter eleven-row system at N=11 is not settled by this family."]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# The corrected exact $N=11$ full top run

Let $a\ge2$, $b\ge1$, and let $R$ be monic of degree $11$. In the exact-open pattern
$$G=X^a(X-z)^b(X-c)R(X),\qquad n=a+b+12,$$
with $0,z,c$ distinct and $R(0)R(z)R(c)\ne0$, assign **twelve** orders
$$n-1,n-2,\ldots,n-12$$
to $z$ and order $2$ to the simple terminal $c$.

This configuration is impossible in characteristic zero for every stated integer $a,b$, with
repeated and nonreal residuals allowed. All twelve orders are strictly higher than the automatic
multiplicity-$b$ rows, including the lowest $n-12=a+b>b$. The proof applies on actual associated
residue fields, including embedded nonreduced structure.

**Shorter assignment caveat:** the literal eleven-row list $n-1,\ldots,n-11$ remains open. It
determines $q_1,\ldots,q_{11}$ but does not imply the next error coefficient $q_{12}$ vanishes.
With [[fam/incidence-simple-terminal-n12]], [[fam/incidence-simple-terminal-n13]], and
[[fam/incidence-simple-terminal-n14]] now closed, the next full-top degree is $N=15$; no all-$N$
induction or general Casas–Alvero statement follows.
