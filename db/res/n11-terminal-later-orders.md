---
id: res/n11-terminal-later-orders
title: "Eleven top orders plus terminal orders 3 and 2 have positive shifted resultant"
kind: result
status: proved
tags: [n11, later-terminal, positive-shift, associated-prime]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/n11-simple-terminal-resultant]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# A terminal alternative to the missing twelfth error coefficient

The simple-terminal Hasse derivative $H_3G(t)$ supplies a new polynomial
$$S_{11}=A_0\widehat R+A_1\widehat D+t^2u^2\widehat E,\qquad \widehat E=11!R''(t),$$
with coefficients $A_0=a(a-1)u^2+2abtu+b(b-1)t^2$ and $A_1=2atu^2+2bt^2u$. Normalization is exactly
$$H_3G(t)=\frac{t^{a-2}u^{b-2}}{2\cdot11!}S_{11},$$
including $b=1$: $u\ne0$ by exact openness, and no associated prime is inverted. The pair $T_{11},S_{11}$
has degrees $12,13$ with nonzero leading coefficients, hence no infinity escape.

Exact SymPy and independent Sage computations give 3,722 unshifted terms, 286 of them negative, but
$$a=A+2,\quad b=B+1\qquad\Longrightarrow\qquad
\operatorname{Res}(T_{11},S_{11})\text{ has all 4,199 coefficients strictly positive.}$$
The positive integer cannot vanish on a characteristic-zero associated residue field. This is a
genuine arbitrary-parameter A exclusion on the exact-open pattern, using only originally assigned
terminal orders $3,2$, not an assumption that $Q_{12}=0$.
