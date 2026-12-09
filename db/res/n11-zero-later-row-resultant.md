---
id: res/n11-zero-later-row-resultant
title: "All 12401 coefficients are positive in the arbitrary-parameter N=11 zero-row resultant"
kind: result
status: proved
tags: [n11, zero-later-row, arbitrary-parameters, positive-resultant]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/general-n-positive-reduced-blocks]
  - [distinct_from, res/n11-terminal-later-orders, "The added original row is order a+b at zero, not terminal order 3."]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# A positive resultant from the actual original zero row

With $z=1,t=u+1$, the eleven top equations determine the residual through $q_{11}$, without setting
$Q_{12}=0$. Direct expansion of $[X^{a+b}]G$ gives the original zero-row normalization
$$H_{a+b}G(0)=-\frac{\widehat Z_{a,b}}{12!},\qquad
\widehat Z_{a,b}=Q_{12}-(a+b+1)_{12},$$
where $(x)_{12}$ is the rising factorial. The terminal input remains
$$T_{11}=((a+b)u+b)\widehat R+u(u+1)\widehat D.$$
Both have degree $12$ in $u$, with nonzero leading coefficients throughout the integer domain, so
there is no degree-drop or projective-infinity exception.

Exact SymPy subresultants and an independent Sage division-free $24\times24$ determinant agree on
**12,401 strictly positive coefficients** for $\operatorname{Res}_u(T_{11},\widehat Z_{a,b})$.
Its support is every $(i,j)$ with $i,j\ge0$ and $i+j\le156$, except $(0,0)$ and $(156,0)$; hence the
resultant is a positive integer at every $a\ge2,b\ge1$. No parameter shift is needed. Fixed
$(2,1)$ and $(3,1)$ evaluations agree with the accepted scaled resultants, and a third semantic
audit rebuilt all 576 matrix entries and literal Hasse normalizations.

On an associated residue field these two actual equations would therefore force a positive integer
to vanish in characteristic zero. This is exact-open A only, not universal B/C/D or an all-$N$ result.
