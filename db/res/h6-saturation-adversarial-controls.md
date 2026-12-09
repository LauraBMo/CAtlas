---
id: res/h6-saturation-adversarial-controls
title: "h6 saturation, signed-weight violation, and a derivative-factorization no-go"
kind: result
status: obstruction
tags: [h6, saturation, signed-weights, adversarial-controls]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/h6-moment-obstruction]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Sharp equality and exact countercontrols, not universal counterexamples

For every integer $M\ge6$, the truncated-binomial nodes realize $E=\binom M6$ with unit positive
weights and $b=M-5$. Repeated roots would make a monic sextic vanish at every root and at $0,1$,
contradicting the moment functional, and an independent discriminant identity certifies
nonvanishing. Any stronger inequality would therefore be false even on the unit-weight branch.

Sign-free elimination arguments cannot survive a relaxation of the weights: at
$$X=(-4,-3,-2,-1,2),\qquad u=(1,-6,15,-20,1),\qquad b=15,\quad M=6,$$
direct arithmetic gives $(m_0,\ldots,m_6)=(-9,6,6,6,6,6,726)$ and node values $720$, hence
$E=120>1=\binom66$. Two weights are negative, so this is a signed-weight countermodel only, not a
counterexample to positive multiplicities. It also validates the quotient form
$w=6E/(xF'(x))$ and shows precisely where positivity enters.

For $f(t)=t^5-t^4-t^3-t^2-t-1+i t(t-1)$, direct factor arithmetic gives
$f(i)=0$, $\bar f(i)=-2+2i$, and $\mathcal H'(i)=-12+8i$. Thus a bare $H'=2i\Im\lambda P$ cannot
be used to assert $P>0$ when the remaining conjugate-pair factorization has not been retained.
This invalidates only that incomplete inference; it does not refute [[res/h6-reality-separation]],
which uses the complete pair factorization and a separate vertical-line contradiction. No local
model is an original Abel configuration, associated component, or characteristic-zero D.
