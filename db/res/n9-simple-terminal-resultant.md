---
id: res/n9-simple-terminal-resultant
title: "All 1067 expanded coefficients are positive in the N=9 terminal resultant"
kind: result
status: proved
tags: [residual-degree-9, top-run, positive-resultant, induction-obstruction]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, meth/associated-prime-avoidance]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# Integral reconstruction and a positive $(a,b)$-resultant

After scaling $z=1$ and writing $u=t-1$, the reversed residual coefficients satisfy
$$\mathcal Q_m=m u\mathcal Q_{m-1}+(-1)^m(a)_m.$$
The tenth top row is $\mathcal Q_{10}=0$. Factorial-cleared residual value and derivative blocks give
the terminal polynomial
$$T_9=((a+b)u+b)\widehat R_9+u(u+1)\widehat D_9.$$
Both leading coefficients are nonzero in characteristic zero:
$\operatorname{lc}\mathcal Q_{10}=10!$ and
$\operatorname{lc}T_9=9!(10(a+b)+45)$.

Two independent exact constructors agree that $\operatorname{Res}_u(\mathcal Q_{10},T_9)$ has 1,067
expanded $(a,b)$-coefficients, all strictly positive. Its primitive cofactor has 176 positive
coefficients after removing displayed positive linear factors. A common root on a bad associated
configuration would therefore force a strictly positive integer to vanish in characteristic zero.
The argument uses coefficient polynomials, not a residual splitting or reality hypothesis.

The general reduction
$T_N=(a+b+N/2)\mathcal Q_{N+1}+V_N$ obeys
$\operatorname{Res}(\mathcal Q_{N+1},T_N)=(N+1)!\operatorname{Res}(\mathcal Q_{N+1},V_N)$
when $\deg V_N=N$. Already $V_1$ has a negative coefficient, and the primitive $N=8$ cofactor does not
divide the $N=9$ cofactor. These are precise obstructions to the attempted stable positive-block
induction, not a theorem excluding every other all-$N$ proof.
