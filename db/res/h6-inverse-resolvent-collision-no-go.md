---
id: res/h6-inverse-resolvent-collision-no-go
title: "Inverse shifted-weight resolvent, signed coefficients, and a collision-bound countermodel"
kind: result
status: obstruction
tags: [h6, inverse-resolvent, majorization, collision-bound, countermodel]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/h6-real-pair-sharpness]
  - [uses, res/h6-m8-repeated-pair-elimination]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# A sharp route, and two reasons not to take positivity shortcuts

For six distinct nodes and weights $w_g$, put $A=-F(0)$,
$$N=t^6F(1/t)+At^6,\qquad W=\prod_g(1-x_gt)^{w_g-1}.$$
The zero power sums imply
$$NW\equiv1\pmod{t^6},\qquad N(1)=A.$$
Hence $N$'s coefficients are complete-homogeneous forms of the excess weights and the sufficient
gate $N_j\le\binom{K-7+j}{j}$ gives the normalized geometric bound, sharply on saturation. That
coefficientwise inequality is still open. The realizable two-cubic $(\ell,v)=(2,1)$ has
$N=1-t^3/2$, so blanket positivity of these coefficients is false.

Independently, an exact real one-real/two-pair model with $(b,k,m,n)=(1,1,1,2)$ and $M=8$ has
$$1<E<\frac65,$$
with exact interval root isolation and every reality/distinctness/discriminant sign, moment,
endpoint and weighted node remainder verified. It refutes the conjectural collision-only bound
$E\le\binom{b+5}{6}$ at $b=1$, while retaining the accepted $E<28$ statement. It is a local
algebraic countermodel, not an original associated component: an original model would require
$N\ge9$ and $E\ge84$. General asymmetric positivity and the inverse majorization gate remain open.
