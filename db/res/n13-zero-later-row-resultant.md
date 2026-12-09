---
id: res/n13-zero-later-row-resultant
title: "All 22364 coefficients are positive in the N=13 zero-later-row resultant"
kind: result
status: proved
tags: [n13, zero-later-row, arbitrary-parameters, positive-resultant]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/n12-zero-later-row-resultant]
  - [distinct_from, res/n13-simple-terminal-resultant, "This uses actual order a+b at zero rather than the fourteenth top equation Q14=0; the zero-row parity is minus."]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Minus-sign zero-row identity and saturated positive support

The original zero coefficient satisfies
$$H_{a+b}G(0)=-\frac{\widehat Z_{13}}{14!},\qquad
\widehat Z_{13}=Q_{14}-(a+b+1)_{14}.$$
More generally, $(N+1)!Z^{long}_N=Q_{N+1}+(-1)^N(a+b+1)_{N+1}$, consistently with $N=11,12$.
The next coefficient $Q_{14}$ is used algebraically but is not an assigned zero row at $z$.
Both $T_{13}$ and $\widehat Z_{13}$ have degree $14$, with nonzero leading coefficients
$14!(a+b+13/2)$ and $14!$, excluding degree drop and projective infinity.

A direct-weighted division-free $28\times28$ determinant and an independent literal-inverse/direct
original-zero Sage resultant agree on **22,364 strictly positive coefficients**, total degree 210,
and full support except $(0,0)$ and $(210,0)$. The integer content is
$2^{140}3^{70}5^{28}7^{16}11^{14}13^{14}$, and the primitive cofactor is also positive. A third
constructor verifies every input map, all 784 matrix entries, parity through $N=13$, fixed scalar
resultants and a new $b=19$ Hasse regression.

The degree-17 raw word $(1^{13},0,2,0)$ separately passes literal, Hessenberg and ordered-composition
constructors, 65,535 summands including the extra dummy $F_{16}$, and all 16 original Hasse rows by
two methods. It is not an exact-open root model or critical-determinant claim. No all-$N$ resultant,
support or universal IA/PH/Hypothesis-L/CA induction is inferred.
