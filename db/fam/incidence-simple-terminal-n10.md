---
id: fam/incidence-simple-terminal-n10
title: "Residual degree ten: simple-terminal top run for arbitrary centre multiplicities"
kind: family
status: excluded
tags: [component-incidence, residual-degree-10, simple-terminal, top-run]
characteristic: 0
rel:
  - [part_of, fam/word-universe]
  - [settled_by, res/n10-simple-terminal-resultant]
  - [distinct_from, fam/incidence-simple-terminal-n9, "N=9 and N=10 are different residual degrees and separate positive resultants; after the full N=11 certificate the next full-run member is N=12, while the shorter N=11 assignment remains separate."]
support: text
created: 2026-12-05
updated: 2026-12-06
---

# The exact $N=10$ top-run family

For $a\ge2$, $b\ge1$, and monic $R$ of degree $10$, consider
$$G=X^a(X-z)^b(X-c)R(X),\qquad n=a+b+11,$$
with $0,z,c$ distinct and $R(0)R(z)R(c)\ne0$. Assign the eleven orders $n-1,\ldots,n-11$ at $z$
and order $2$ at the simple terminal $c$.

Every such configuration is impossible in characteristic zero, with repeated or nonreal residual
roots allowed. The proof applies on every associated residue field with these exact data, including
embedded and nonreduced primes. The corrected full $N=11$ top run is settled by [[res/n11-simple-terminal-resultant]], so the next
full-top-run degree is $N=12$. The literal shorter eleven-row assignment at $N=11$ and all other
collision faces remain outside this family; no all-$N$ induction follows.
