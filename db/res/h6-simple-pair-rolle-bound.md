---
id: res/h6-simple-pair-rolle-bound
title: "A sharp Rolle chain closes the h=6 simple-pair weight scope"
kind: result
status: proved
tags: [h6, newton-derivative, rolle-chain, unequal-weights]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/h6-reality-separation]
  - [uses, res/h6-moment-obstruction]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Newton's high derivative and the sharp real-root count

For the weighted repeated-root polynomial $\Psi$, the complete moments imply
$$\Psi^{(M-6)}(t)=(M-6)!\binom M6\left(t^6-\frac E{\binom M6}\right).$$
When $m=n=1$, initially $N_{\mathbb R}(\Psi)=b+k$ and $M-6=b+k-2$. The final derivative has exactly
two real roots $\pm c$, where $c^6=E/\binom M6$. Rolle's bounds are consequently sharp at every
intermediate order. No extra real derivative root can leave $[-s,1]$, so $c\le1$ and
$$E\le\binom M6.$$
If $c=1$, the root $1$ must persist through the whole chain, requiring $M-6<b$, equivalently $k=1$;
conversely $k=1$ does give equality. The independent exact algebraic controls include unequal
integral weights and all six moment/node laws. The argument stops for $m+n\ge3$, when the initial
Rolle count has slack $2m+2n-4$.

At the fixed tuple $(b,k,m,n)=(1,2,1,1)$, $M=7$, an additional independent exhaustive elimination
reproduces this exclusion: $q(T+7)$ has every coefficient positive after the exact scalar equation
$q(E)=0$, and the separate $A=B$ original equations generate the unit ideal. Denominator and
collision branches are certified. That is an independent certificate within this broader scope,
not a second family or an original associated countermodel.
