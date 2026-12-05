---
id: res/h4-omitted-slot-bound
title: "A real-sextic argument and a universal binomial bound close the h=4 omitted slot"
kind: result
status: proved
tags: [h4, real-sextic, conjugate-closure, nonnegative-shift]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, meth/associated-prime-avoidance]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# From four shifted moments to $E\le\binom M4$

Collision-safe transport gives
$$e_4(D_d)=e_4(D_z)+q^4\binom N4,$$
while the first three power sums vanish at $z$. With $M$ the number of residual distances at $z$ and
$E=\binom N4$, omission forces $p_4(D_z)=4q^4E$. After normalizing the four distinct distances, the
weighted moments satisfy $m_1=m_2=m_3=M$ and $m_4=M+4E$.

The node cubic has real product and $s_1-s_2$, and every weighted derivative scalar equals $4E>0$.
If its nonreal part were nonzero, the real sextic $H=f\bar f$ would give
$H'(\lambda)=2i\eta\,4E/\omega$ at every original root, whereas conjugate-pair factorization gives
$2i\operatorname{Im}\lambda$ times a positive number. All three nodes would lie in one open
half-plane, contradicting the real first moment. Hence the cubic is real; the moment determinant
$-Mb<0$ leaves exactly one conjugate pair and one real node, with equal pair weights.

In the unequal-weight branch, one real cubic controls the target $E$. Its target resultant has
positive leading coefficient and negative $e$-discriminant, so $\mathcal R(C)\ge0\iff C\ge E$.
Substitution $b=B+1,m=K+1,k=L+1$ makes $27\mathcal R(\binom M4)$ a polynomial with 2,951 nonnegative
coefficients, proving $E\le\binom M4$. The equal-weight case has a separate direct ratio bound. But
$N=M+a>M$ forces $E=\binom N4>\binom M4$, a contradiction.

The complex embedding is applied only to a finitely generated characteristic-zero field. A literal
$\mathbb F_{1487}$ associated example marks the modular boundary and is not characteristic-zero D.
