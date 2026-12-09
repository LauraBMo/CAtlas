---
id: res/h6-weighted-discriminant-identity
title: "The h=6 node laws multiply to a weighted discriminant identity"
kind: result
status: proved
tags: [h6, discriminant, node-laws, reformulation]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/h6-moment-obstruction]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# An exact reformulation, not a general discriminant bound

On the accepted one-real/two-pair reduction, let $F$ be the squarefree node polynomial with weights
$b,k,m,m,n,n$, and put $W=bkm^2n^2$. The six node laws and $C=6E=-MF(0)$ multiply to
$$W\operatorname{Disc}(F)=M^6(-F(0))^5.$$
The degree-six sign is $\operatorname{Disc}(F)=-\prod_gF'(x_g)$, and every conjugate-pair distance
is retained. Consequently
$$E\le\binom M6\iff W\operatorname{Disc}(F)\le M^6\binom{M-1}{5}^5.$$
At the regular hexagon $F=t^6-1$, both sides saturate. This identity supplies no general upper bound
on the weighted discriminant; arbitrary asymmetric weights and the Hasse-gap branch remain open.
It is used, but not assumed to prove the bound, in the separate even repeated-pair certificate.
