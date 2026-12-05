---
id: res/open-binary-n6-incidence
title: "Fifteen exhaustive faces close configuration-open binary incidence through degree six"
kind: result
status: proved
tags: [binary, configuration-open, full-column-minors, exhaustive-certificate]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, meth/associated-prime-avoidance]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# Allocation-complete full-column elimination

For positive residual degree, normalize $A=R/R(0)$, so $a_0=1$. Each higher Hasse row becomes an
exact row $\mathcal Ba=0$ in the common residual coefficients. A full-column nonzero minor forces
$a=0$, contradicting $a_0=1$. Two such minors vanish simultaneously only if their numerator
resultant vanishes.

The exhaustive registry contains fifteen root/multiplicity faces. It uses 144 coprime-minor pairs
with nonzero integer resultants and 45 immediate Hasse-gap contradictions. Denominators involve only
$t$ and $t-1$, hence remain nonzero on the open locus. Embedded and nonreduced associated primes are
handled directly in their residue fields, without PH, reality, or residual splitting.

The separate 64-word declared-resultant sweep gives word-specific B certificates, including the
formerly unresolved allocation whose resultant is $676$. These finite computations are exhaustive
only for the stated $n\le6$ classes and are not universal B, C, or a general CA proof.
