---
id: res/n11-simple-terminal-resultant
title: "All 1820 expanded coefficients are positive in the N=11 full-top-run resultant"
kind: result
status: proved
tags: [residual-degree-11, full-top-run, positive-resultant, twelve-orders]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/n10-simple-terminal-resultant]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Integral reconstruction and positive $(a,b)$-resultant

After scaling $z=1$ and setting $u=t-1$, the twelve top equations give
$$B_R(S)\equiv(1+S)^{-a}(1-uS)^{-1}\pmod{S^{13}}.$$
Thus $Q_{12}=12!q_{12}=0$ from the recurrence
$\mathcal Q_m=mu\mathcal Q_{m-1}+(-1)^m(a)_m$. The simple-terminal equation is
$$T_{11}=((a+b)u+b)\widehat R_{11}+u(u+1)\widehat D_{11},$$
with factorial-cleared unsplit residual blocks. Both inputs have degree $12$ in $u$ and leading
coefficients $12!$ and $12!(a+b+11/2)$, nonzero in characteristic zero.

Two independent exact computations—a subresultant evaluation and an independent division-free
Sage $24\times24$ determinant/resultant—agree entry-for-entry. Their expanded $(a,b)$-resultant has
1,820 strictly positive integer coefficients; its primitive nonlinear cofactor has another 247
positive coefficients. Hence a common root on a bad associated residue configuration would force
a strictly positive integer to vanish in characteristic zero. A separate coordinator recomputation
reproduced these 1,820 signs and $\operatorname{Res}(Q,T)=12!\operatorname{Res}(Q,V)$.

The full resultant has total degree $156$, with the primitive cofactor of total degree $24$ and
$b$-degree $12$. The fixed degree-$15$ control separately checks $s=2$, tail degrees $(12,13)$,
all fourteen original Hasse rows and $625$ matrix entries. It is word-specific B only and supplies
no universal determinant or universal IA closure.
