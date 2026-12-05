---
id: meth/associated-prime-avoidance
title: "Associated-prime avoidance and the terminal chart"
kind: method
status: active
tags: [associated-primes, artinian, norm, terminal-chart]
rel:
  - [uses, res/relative-determinant-norm-law]
  - [uses, res/terminal-residue-shear]
  - [attacks, fam/word-n10-w5]
  - [attacks, fam/n35-six-terms]
  - [uses, res/terminal-resultant-factorization]
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Associated-prime avoidance

The gate [[q/universal-ia]] in its honest form:

$$\forall a\ \forall \mathfrak p\in\operatorname{Ass}(A_a):\quad g_a\notin\mathfrak p.$$

A comprehensive proof must handle embedded and nonreduced structure, collisions, coordinate faces,
changing-centre interleavings, leading-degree drops and projective infinity — which is why
"nonzero on a convenient point" and "nonzero as a polynomial" are both insufficient.

What has been built: terminal component-incidence results, the relative determinant/norm law
$\det M_g(t)=C_a\,t^{D\deg g}$ reducing IA to one unproved scalar $C_a\neq0$, the
Rees/Rees-algebra collapse, and the centre-scaling family $R_a(t)$ with $R_a(0)=(-1)^{sD}$ primitive
and $R_a(1)=\operatorname{Res}(P,g)$.

Still missing: a uniform integral cofactor theorem on the terminal chart.
