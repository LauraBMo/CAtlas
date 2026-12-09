---
id: res/h6-two-cubic-moment-family
title: "The exact two-cubic h=6 family satisfies every moment and node law"
kind: result
status: proved
tags: [h6, two-cubic, companion-trace, unequal-weights]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/h6-moment-obstruction]
  - [uses, res/h6-reality-separation]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Companion-trace realization and scalar comparison

For $c=(v/\ell)^{1/3}$, the two pair discriminants are $-3$ and $-3c^2$, so the geometry is one real
node plus two nonreal conjugate pairs. The weights are $(b,k,m,n)=(v,\ell,v,\ell)$, and
$$M=3(\ell+v),\qquad E=\frac{v(\ell+v)}{2\ell}.$$
Companion-matrix traces for $(t-1)^3-c^3$ and $(t-1)^3+1$ prove all six complete shifted moments.
Literal product reduction verifies every node law and both endpoint identities; the root $t=0$ of
the second cubic envelope is retained as the collision node $b=v$.

Writing $\rho=v/\ell$ gives $E=\rho M/6$ and $\rho<M/3$. If $M\ge9$, then
$\rho<M-1\le\binom{M-1}{5}$, hence $E<\binom M6$. The only integral possibility $M=6$ forces
$\ell=v=1$ and equality. All local models are exact over their algebraic coefficient field, but
fractional $E$ values and arbitrary coordinates are not promoted to original associated examples.
An original higher-row scalar would contradict $\binom N6>\binom M6$.
