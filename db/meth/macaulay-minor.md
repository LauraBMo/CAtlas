---
id: meth/macaulay-minor
title: "Nonzerodivisor ⇔ a nonzero critical Macaulay minor"
kind: method
status: active
tags: [macaulay, artinian, nzd, determinant]
rel:
  - [uses, res/universal-ia-gate]
  - [attacks, fam/word-y4-block]
  - [attacks, fam/n35-six-terms]
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# The critical Macaulay minor

Sharp finite criterion for the IA gate. With the reduced prefix ideal
$P_a=(U_r,\dots,U_{L-1})$, $A=S/P_a$, $g=U_L$, and
$\sigma=\sum_{d=r}^{L-1}(d-1)$, $D=\prod_{d=r}^{L-1}d$:

$$g \text{ is a nonzerodivisor on } A \iff A_\sigma \xrightarrow{\;\cdot g\;} A_{\sigma+L}
\text{ is injective},$$

i.e. a specific $D\times D$ matrix is invertible. Smallest concrete instance: $n=10$, $w=4$,
a $42\times42$ map $A_{11}\to A_{19}$.

Two hard-won facts:

* every individual short-residue shear gives $M_{\rho_i}=T_iM_g$ with $T_i\in GL(q,\mathbb Z)$ —
 so complete row lattices, Smith invariants and maximal-minor gcds are **unchanged** by residue
 replacement; changing residues cannot manufacture a nonzero minor;
* rank deficiency $k$ mod $p$ forces $p^k$ into every maximal minor, so a universal minor theorem
 must control bad primes, not bypass them.
