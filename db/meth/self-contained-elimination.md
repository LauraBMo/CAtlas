---
id: meth/self-contained-elimination
title: "Self-contained elimination: triangular Hasse recurrences + Macaulay determinant"
kind: method
status: active
tags: [elimination, macaulay, exact, support-strata]
rel:
  - [uses, meth/macaulay-minor]
  - [attacks, fam/n-5-1-5-simple-centroid]
  - [attacks, q/n20-seven-roots]
  - [attacks, q/n24-six-roots]
refs: [ref/diaz-toca-gonzalez-vega-2006]
links:
  - title: "Díaz-Toca–González-Vega via zbMATH"
    url: "https://zbmath.org/?q=ti%3ACasas-Alvero"
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Self-contained elimination

The workhorse of every completed support stratum. For a fixed support $e=(n,j,l,m,r)$ and a
choice of witness roots $\theta_q$ at the informative rungs $e_q$:

$$A_0=1,\qquad A_q=-\sum_{i<q}\binom{e_i}{e_q}A_i\theta_q^{e_i-e_q},$$

which is just $H_{e_q}f(\theta_q)=0$ written triangularly ($\binom{e_i}{e_q}=0$ for $i>q$), plus the
residual at each used root,

$$F(u)=\frac{f(u)}{u^r}=\sum_i A_i u^{e_i-r}=0.$$

The recurrence is **integral and unique** — no pivot or rank alternative is hidden. Coefficient
nonvanishing is deliberately dropped, which enlarges the system and is therefore valid for an
exclusion proof.

Homogenise and build the square Macaulay matrix of degree $d=1+\sum_i(d_i-1)$; a nonzero integer
determinant, or a nonzero determinant modulo one good prime, excludes the chart over $\mathbb Q$.
Every completed degree-20/24/35 support result in this database uses exactly this scheme.
