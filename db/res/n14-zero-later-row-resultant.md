---
id: res/n14-zero-later-row-resultant
title: "All 29159 coefficients are positive in the N=14 zero-later-row resultant"
kind: result
status: proved
tags: [n14, zero-later-row, arbitrary-parameters, exact-interpolation]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/n13-zero-later-row-resultant]
  - [uses, res/n14-simple-terminal-resultant]
  - [distinct_from, res/n14-simple-terminal-resultant, "The zero-later-row has fourteen top rows and actual order a+b at zero, not the fifteenth top equation Q15=0."]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Plus-sign zero row and exact tensor-grid interpolation

The original zero coefficient satisfies
$$H_{a+b}G(0)=-\frac{\widehat Z_{14}}{15!},\qquad
\widehat Z_{14}=Q_{15}+(a+b+1)_{15},$$
with **plus** before the rising factorial. $Q_{15}$ is not assigned at $z$. $T_{14}$ and
$\widehat Z_{14}$ have degree $15$ and leading coefficients $15!(a+b+7)$ and $15!$, respectively,
so no degree drop or projective-infinity escape occurs.

Every Sylvester permutation has relative-index sum $15^2$, and its fifteen $T$-rows contribute at
most fifteen additional parameter degrees. Thus $\operatorname{Res}_u(T_{14},\widehat Z_{14})$
has total degree at most $240$, so exact scalar resultants on $0,\ldots,240$ per variable determine
it uniquely. Two independent exact reconstructions use forward differences and transposed
divided differences over the full $241^2$ grid; this is rational interpolation, not modular or
numeric evidence. They agree on **29,159 strictly positive coefficients**, saturated triangular
support through degree $240$ except $(0,0)$ and $(240,0)$, and a positive primitive cofactor with
content $2^{162}3^{81}5^{33}7^{30}11^{15}13^{15}$.

All 900 matrix entries, off-grid/scalar/Sylvester controls, parity through $N=14$, Hasse gaps with
$b>14$ and literal degree-18 word $(1^{14},0,2,0)$ were verified independently. That word passes
three constructors with 131,071 composition summands and all 17 original rows. A stopped generic
symbolic determinant was not used. No all-$N$ support/positivity induction or universal IA/PH/L/CA
claim follows.
