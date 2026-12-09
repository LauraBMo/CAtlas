---
id: res/n13-simple-terminal-resultant
title: "All 2865 expanded coefficients are positive in the N=13 full-top-run resultant"
kind: result
status: proved
tags: [residual-degree-13, full-top-run, positive-resultant, fourteen-orders]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/n12-simple-terminal-resultant]
  - [uses, res/general-n-positive-reduced-blocks]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Full and doubled-reduced positive resultants at residual degree thirteen

After $z=1,u=t-1$, the fourteen top equations determine $Q_{14}=14!q_{14}=0$, while the terminal
equation is $T_{13}=((a+b)u+b)\widehat R_{13}+u(u+1)\widehat D_{13}$. Both inputs have degree $14$,
with leading coefficients $14!$ and $14!(a+b+13/2)$, so no degree drop or infinity escape occurs.

Direct SymPy and independent Sage $28\times28$ determinant/resultant calculations agree on **2,865
strictly positive** $(a,b)$-coefficients. After $a=A+2,b=B+1$, all **3,060** coefficients are also
strictly positive. The primitive nonlinear cofactor has 330 positive terms. Since $V_{13}$ is only
half-integral, the independent reduced determinant uses $\widetilde V_{13}=2V_{13}$ and proves
$$\operatorname{Res}_u(Q_{14},T_{13})
=\frac{14!}{2^{14}}\operatorname{Res}_y(\mathcal A_{14},\widetilde W_{13}),\qquad
\frac{14!}{2^{14}}=\frac{42567525}{8}.$$
Rescaling both complete dictionaries maps every reduced coefficient to an integral full coefficient;
the substitution sign is $(-1)^{14\cdot13}=1$.

The fixed degree-$17$ word $(1^{14},2,0)$ independently checks all sixteen original Hasse rows,
32,767 composition summands and 841 critical-matrix entries. Bareiss and Berkowitz give
$$301018198891882545476949392668753920000000000000
=2^{42}3^{13}5^{13}\cdot37\cdot421\cdot287812909\cdot7844269\ne0.$$
That is one fixed-word B control only. Thirteen shorter top rows, collision faces, $N\ge15$,
all-$N$ induction and universal IA/PH/Hypothesis L/CA remain outside this result.
