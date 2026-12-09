---
id: res/n12-simple-terminal-resultant
title: "All 2303 expanded coefficients are positive in the N=12 full-top-run resultant"
kind: result
status: proved
tags: [residual-degree-12, full-top-run, positive-resultant, thirteen-orders]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/n11-simple-terminal-resultant]
  - [uses, res/general-n-positive-reduced-blocks]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Full and reduced positive resultants at residual degree twelve

After scaling $z=1$ and setting $u=t-1$, the thirteen top equations give
$$B_R(S)\equiv(1+S)^{-a}(1-uS)^{-1}\pmod{S^{14}}.$$
Thus $Q_{13}=13!q_{13}=0$ from $Q_m=muQ_{m-1}+(-1)^m(a)_m$. The original terminal equation is
$$T_{12}=((a+b)u+b)\widehat R_{12}+u(u+1)\widehat D_{12},$$
with factorial-cleared unsplit residual blocks. Both inputs have degree $13$ in $u$ and leading
coefficients $13!$ and $13!(a+b+6)$, nonzero throughout the integer parameter domain.

Exact direct SymPy and independent Sage $26\times26$ determinant/resultant computations agree on
**2,303 strictly positive** expanded $(a,b)$-coefficients. After $a=A+2,b=B+1$, all **2,471**
coefficients are again strictly positive. The primitive nonlinear factor has 287 positive terms.
An independent reduced $25\times25$ computation confirms the scaling
$$\operatorname{Res}_u(Q_{13},T_{12})=13!\operatorname{Res}_y(\mathcal A_{13},W_{12}),$$
including the sign $(-1)^{12\cdot13}=1$ and every reduced coefficient. Hence a common root on a
bad associated residue configuration would force a positive integer to vanish in characteristic
zero.

The fixed degree-$16$ word $(1^{13},2,0)$ separately checks all fifteen original Hasse rows and
729 critical-matrix entries. Bareiss and Berkowitz give the same nonzero determinant
$$-3^{13}5^{13}7^{12}\cdot408082925744022559.$$
That is one word-specific B control, not a universal determinant. The shorter twelve-row system,
collision faces, $N\ge15$, all-$N$ induction and universal IA/PH/Hypothesis L/CA remain open.
