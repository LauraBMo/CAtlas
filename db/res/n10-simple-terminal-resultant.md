---
id: res/n10-simple-terminal-resultant
title: "All 1410 expanded coefficients are positive in the N=10 terminal resultant"
kind: result
status: proved
tags: [residual-degree-10, positive-resultant, top-run, induction-obstruction]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/n9-simple-terminal-resultant]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# Integral reconstruction and positive $(a,b)$-resultant

After scaling $z=1$ and writing $u=t-1$, the reversed residual coefficients satisfy
$$\mathcal Q_m=m u\mathcal Q_{m-1}+(-1)^m(a)_m,$$
so the eleventh original row is $\mathcal Q_{11}=0$. Factorial-cleared residual values and
derivatives give
$$T_{10}=((a+b)u+b)\widehat R_{10}+u(u+1)\widehat D_{10}.$$
Their leading coefficients are $\operatorname{lc}\mathcal Q_{11}=11!$ and
$\operatorname{lc}T_{10}=11!(a+b+5)$, nonzero in characteristic zero.

Two independent exact constructors agree that $\operatorname{Res}_u(\mathcal Q_{11},T_{10})$ has
1,410 expanded $(a,b)$-coefficients, all strictly positive; the primitive residual has another 210
positive coefficients. Thus a common root on a bad associated configuration would force a strictly
positive integer to vanish in characteristic zero. This proves the exclusion without PH, residual
splitting, reality, or reducedness assumptions. An independent coordinator recomputation obtained
the same 1,410 coefficients and verified
$\operatorname{Res}(Q,T)=11!\operatorname{Res}(Q,V)$ with the degree-drop factor retained.

The general reduced polynomial $V_1$ still has signed coefficients, and exact division gives a
nonzero remainder of $P_{10}$ modulo $P_9$, so no stable positive-cofactor induction follows. The
complete saved $22\times22$ Bareiss and raw fixed-word controls passed. $N=11$ is the next
uncertified computation, not an all-$N$ or universal CA claim.
