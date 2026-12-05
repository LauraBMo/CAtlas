---
id: res/initial-macaulay-rank-gap
title: "Named-generator initial Macaulay blocks have a fixed rank deficit"
kind: result
status: obstruction
tags: [macaulay, initial-block, rank-obstruction, sparse-fill-in]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, meth/macaulay-minor]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# Sparse initial rows do not contain the critical certificate

At degree $t\ge r$, under the stated nonzero pure-axis coefficient hypothesis, initial fill-in is
exactly the set of monomials with terminal-variable exponent at least $r$. Its rank is
$$\binom{t-r+s-1}{s-1},$$
so the ambient nullity is
$$\sum_{a<r}\binom{t-a+s-2}{s-2}.$$
At the binary critical degree this nullity is $r$. Common Hilbert data or pure-axis support therefore
cannot substitute a sparse initial block for the full determinant.

This is a theorem about the named weighted/monomial initial generator rows only. It does not rule
out other filled-in Gröbner, border-basis, or section constructions, and it is not a universal
nonvanishing counterexample.
