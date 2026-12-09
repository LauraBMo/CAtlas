---
id: res/h6-even-repeated-pair-bound
title: "The even repeated-pair h=6 family has a positive five-factor defect"
kind: result
status: proved
tags: [h6, even-family, repeated-pairs, exact-inequality]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/h6-weighted-discriminant-identity]
  - [uses, res/h6-simple-pair-rolle-bound]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Explicit classification and binomial defect

The moment equations force
$$H=t^4+\frac Bm t^2+\frac{B(B+m)}{2m^2},\qquad M=2B+4m,$$
and the $y$-quadratic under $H$ has discriminant $-B(B+2m)/m^2<0$, proving exactly two nonreal
conjugate pairs. All six moments and node laws hold, with
$$E=\frac{B(B+m)(B+2m)}{6m^2}=\frac{M(M-2m)(M-4m)}{48m^2}.$$
Define
$$D=m^2\prod_{j=1}^5(M-j)-15(M-2m)(M-4m).$$
Then
$$\binom M6-E=\frac{M}{720m^2}D\ge0,$$
by $m^2\ge1$, $(M-1)(M-3)(M-5)\ge15$ and the exact comparison of the remaining two factors.
Equality requires $m=1$ and $M=6$, hence $B=1$ and $F=t^6-1$.

Symbolic checks and independent `Fraction`/Newton/custom-Bareiss computations verify all controls,
including rational $E$ values. Those values belong only to local algebraic moment models; no local
example is promoted to an original associated or D configuration. General asymmetric weights are
not covered by this common-weight even branch.
