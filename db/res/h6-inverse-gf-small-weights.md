---
id: res/h6-inverse-gf-small-weights
title: "Inverse generating-function gate for real-node-only and integral M<=8 models"
kind: result
status: proved
tags: [h6, inverse-resolvent, generating-function, small-weights, noninteger-continuation]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/h6-real-pair-sharpness]
  - [uses, res/h6-m8-repeated-pair-elimination]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Exact Taylor signs, finite partitions, and a safe noninteger branch

For $b=m=n=1$ and real $\gamma=k-1\ge1$, the inverse factors give
$$N_j=(-s)^j\binom{\gamma+j-1}{j}.$$
The value and all derivatives at $s=1$ make $A<0$ for $s>1$ and $A=0$ at $s=1$, so an actual
positive model has $0<s<1$ and all coefficient gates for real $K\ge6+\gamma$. Signed coefficients
present no obstruction.

The finite positive-integral partition through $M=8$ leaves only the mixed $(2,2,1,1)$ and repeated
$H_{24}$ cases. The mixed alternating-sum inequalities are exact; on both $H_{24}$ roots an inverse
recurrence and an explicit binomial constructor agree, with every strict gate difference positive.
Thus every integral $M\le8$ real-pair model satisfies the full gate.

Near rigid $K=6$, the full-moment Jacobian has determinant $1440$ and $dr/d\gamma=-23/45$, giving
a unique analytic continuation with $s<1$ and strict gates for sufficiently small real $\gamma>0$.
A separate formal $\gamma=1/2$ example shows scalar positivity alone is insufficient; it is not a
realizable or inverse-gate countermodel. $M\ge9$, asymmetric/non-envelope branches and noninteger
excursions away from the base remain open.
