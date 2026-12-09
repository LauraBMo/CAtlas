---
id: res/h6-m8-repeated-pair-elimination
title: "Exhaustive M=8 repeated-pair elimination with a positive shifted octic"
kind: result
status: proved
tags: [h6, m8, repeated-pair, groebner, exact-elimination]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/h6-reality-separation]
  - [uses, res/h6-moment-obstruction]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Every real branch at the first repeated-pair scope

The univariate eliminant factors as
$$(A-2)^4(7A^2-34A+42)^3D(A)H_{24}(A).$$
At $A=2$, the triangular equations force $r=2$ and therefore $A=B$. The quadratic and quartic
satisfy $7(A-17/7)^2+5/7>0$ and $3(A-3)^4+2(A-3)^2+3>0$. Independently, the literal $A=B$
equations imply $3Q^2-8Q+6=0$, with discriminant $-8$.

On $H_{24}$, denominator and $A-B$ coprimality preserve every nonsingular branch. The scalar
$E=rPQ/6$ satisfies an explicit octic $q(E)=0$, independently obtained by direct quotient arithmetic
and `minpoly`, and every coefficient of $q(T+28)$ is strictly positive. Thus $E<28$. SymPy pair
recurrences and independent Sage companion/Singular computations also reduce all six moments,
both endpoints and every correctly weighted node-law remainder to zero.

This is an exhaustive real-pair exclusion for $(1,1,1,2)$ and pair exchange, not an assertion
that every algebraic eliminant point satisfies real-pair inequalities or that arbitrary weights
are closed. Original higher-row models need $E\ge84$ and do not lift from this scope.
