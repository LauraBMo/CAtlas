---
id: res/two-singleton-critical-minor
title: "Two singleton centres force a common binomial prime and determinant one modulo it"
kind: result
status: proved
tags: [critical-minor, binary-words, binomial-gcd, complete-h]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, meth/macaulay-minor]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# Binomial arithmetic supplies the minor automatically

The subset identity
$$\binom ni\binom{n-i}{j-i}=\binom nj\binom ji$$
proves $\gcd(\binom ni,\binom nj)>1$: coprimality would force $\binom ni$ to divide the strictly
smaller $\binom ji$. For a prime $\ell$ in this gcd, both non-dummy $F_i,F_j$ vanish, and the literal
recurrence gives $U_d\equiv(-1)^dh_d(x,y)\pmod\ell$ at every degree.

The signed complete-h forms $v_q=(-1)^qh_q$ and $v_{q+1}$ have integral Sylvester determinant $1$:
at a root $\alpha$ of $1+\cdots+X^q$, one has $\alpha^{q+1}=1$, $\alpha\ne1$, and
$1+\cdots+X^{q+1}$ evaluates to $1$. Reduction modulo $\ell$ therefore makes the determinant of the
actual $(U_r,U_{r+1})$ matrix congruent to $1$. It is a nonzero integer, so the tail is regular and
associated-prime avoidance follows without first assuming PH.

Separately, weighted/monomial initial Macaulay blocks have a computable rank deficiency, recorded in
[[res/initial-macaulay-rank-gap]]; they cannot replace this full determinant.
