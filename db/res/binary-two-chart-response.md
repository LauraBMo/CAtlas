---
id: res/binary-two-chart-response
title: "Two unrestricted integral chart contractions detect all binary associated factors"
kind: result
status: proved
tags: [binary-forms, chart-contractions, degree-drops, infinity]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, meth/associated-prime-avoidance]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# The two-chart associated-response theorem

Let $u,g\in\mathbb Z[x,y]$ be nonzero homogeneous of positive declared degrees with nonzero declared
resultant. Define
$$J_y=(u(x,1),g(x,1)),\qquad J_x=(u(1,x),g(1,x)),$$
and their unrestricted contractions $J_x\cap\mathbb Z=D_x\mathbb Z$ and
$J_y\cap\mathbb Z=D_y\mathbb Z$, with $D_x,D_y>0$. For a prime field $k$ with $u\ne0$, an actual
associated prime of $k[x,y]/(u)$ contains $g$ exactly when the characteristic divides $D_xD_y$. If
$u=0$, failure occurs exactly when $g=0$.

The local scalar statement follows by considering $M=\mathbb Z[x]/J$: its integer annihilator is
$D\mathbb Z$, so it has exponent $D$. Nonunit reduction modulo $p$ forces $p\mid D$; unit reduction
makes $M$ $p$-divisible, impossible for a nonzero $p$-primary part of a bounded-exponent group. A
homogeneous common factor appears in at least one chart, including degree drops and projective
infinity. No flatness, reducedness, or primary-decomposition transport is assumed.

Complete computations cover 64 genuine binary words of degrees $4,5,6$: all declared resultants are
nonzero, all 128 contractions have integral cofactors and standard-basis/lift certificates, and only
two charts have strict bounded-versus-unrestricted saturation. This is a scoped C/A response under
the resultant hypothesis, not a universal proof that the resultant is nonzero.
