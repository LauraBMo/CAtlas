---
id: res/hankel-single-gap-ranks
title: "x^d − A x^(d−r): only Γ_r is nonsingular, for every r"
kind: result
status: obstruction
tags: [hanken, gamma, propagation, monopontone, all-n]
characteristic: 0
rel:
  - [part_of, q/casas-alvero]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# One gap, placed anywhere

In moment coordinates, $T_k(x)=\sum_{j\le k}\binom kj m_jx^{k-j}$ and $\Gamma_k$ is the Hankel
matrix of the Laurent coefficients of $\rho_k/T_k$ with $\rho_k=T_d\bmod T_k$. For
$f=x^d-Ax^{d-r}$, $1\le r<d$, $A\ne0$:

$$\det\Gamma_r=(-1)^{(r+1)(2d-r)/2}\,\frac{\bigl(\binom dr-1\bigr)^rA^d}{\binom dr^d},$$

and $\Gamma_k$ is singular for every $k\ne r$.

## Consequence

Since $r$ ranges over all internal degrees, this single family refutes, at every internal index,
each of: upward propagation of singularity, downward propagation, interval singularity, monotone
corank, and persistent corank. Any "nearest-neighbour" or monotonicity heuristic is dead before it
starts.

Checked by hand at $d=4$, $r=2$: $T_2=x^2-A/6$, $\rho_2=-5A^2/36$, $h=(0,-5A^2/36,\dots)$,
$\det\Gamma_2=-25A^4/1296$, which is the formula. The general statement is the members' computation;
the $d=4,5$ cases were recomputed independently.

Not a counterexample: $f$ is not pure only when $r\ne d$, and it satisfies all but one condition,
so it is a near-miss family, recorded in `fam/single-gap-ranks`.
