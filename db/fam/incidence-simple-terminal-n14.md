---
id: fam/incidence-simple-terminal-n14
title: "Residual degree fourteen full top run: all fifteen orders, arbitrary centre multiplicities"
kind: family
status: excluded
tags: [component-incidence, residual-degree-14, simple-terminal, full-top-run]
characteristic: 0
rel:
  - [part_of, fam/word-universe]
  - [settled_by, res/n14-simple-terminal-resultant]
  - [distinct_from, fam/incidence-simple-terminal-n13, "The full N=14 sequence has fifteen top equations; N=13 has fourteen. The literal shorter fourteen-row system at N=14 is not settled by this family."]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# The corrected exact $N=14$ full top run

Let $a\ge2$, $b\ge1$, and let $R$ be monic of degree $14$. In the exact-open pattern
$$G=X^a(X-z)^b(X-c)R(X),\qquad n=a+b+15,$$
with $0,z,c$ distinct and $R(0)R(z)R(c)\ne0$, assign **fifteen** orders
$$n-1,n-2,\ldots,n-15$$
to $z$ and order $2$ to the simple terminal $c$.

This configuration is impossible in characteristic zero for every stated integer $a,b$, with
repeated and nonreal residuals allowed. All fifteen orders exceed the automatic multiplicity-$b$
rows, including $n-15=a+b>b$. The proof applies on actual associated residue fields, including
embedded nonreduced structure.

**Shorter assignment caveat:** the literal fourteen-row list $n-1,\ldots,n-14$ remains open. It
determines $q_1,\ldots,q_{14}$ but does not force $q_{15}=0$. The next full-top degree is $N=15$;
no all-$N$ induction or general Casas–Alvero statement follows.
