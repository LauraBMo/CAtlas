---
id: res/n14-simple-terminal-resultant
title: "All 3512 expanded coefficients are positive in the N=14 full-top-run resultant"
kind: result
status: proved
tags: [residual-degree-14, full-top-run, positive-resultant, fifteen-orders]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/n13-simple-terminal-resultant]
  - [uses, res/general-zero-full-structural]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Direct and reduced exact support at residual degree fourteen

The actual fifteen top rows give $Q_{15}=0$ and terminal
$T_{14}=((a+b)u+b)\widehat R_{14}+u(u+1)\widehat D_{14}$, both of degree $15$ in $u$, with leading
coefficients $15!$ and $15!(a+b+7)$. Direct SymPy and independent Sage $30\times30$
division-free determinant computations agree on **3,512 strictly positive coefficients**, with
support $0\le j\le15$, $14\le i\le240-j$. After $a=A+2,b=B+1$, all **3,736** shifted coefficients
are positive on the full trapezoid. The primitive nonlinear factor has 376 full-support positive
terms.

The independent reduced $29\times29$ computation uses integral $V_{14}=T_{14}-(a+b+7)Q_{15}$,
$A_{15}=-Q_{15}(-y)$ and $W_{14}=V_{14}(-y)$, and confirms
$$\operatorname{Res}(Q_{15},T_{14})=15!\operatorname{Res}(A_{15},W_{14})$$
in both complete coefficient dictionaries. Its substitution sign is $(-1)^{15\cdot14}=+1$. All 841
reduced and 900 full matrix entries agree. No autonomous recurrence arises from this scalar identity.

The fixed degree-$18$ word $(1^{15},2,0)$ has all 17 original Hasse rows, 65,535 composition terms and
961 matrix entries checked by two constructors. Bareiss and Berkowitz give
$$-2^{42}\cdot11\cdot13\cdot17^{15}\cdot769\cdot5923\cdot10987\cdot112421809\ne0.$$
That is fixed-word B only, not an associated or universal determinant. Fourteen shorter top rows,
collision faces, $N\ge15$ and universal IA/PH/Hypothesis L/CA remain open.
