---
id: res/gcd-defect-identity
title: "Adjacent-rung gcd defect: deg D_r − deg gcd(D_r,D_{r−1}) = δ_r"
kind: result
status: proved
tags: [gcd, defect, tower, identity]
rel: []
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# The gcd defect identity

With $D_r=\gcd(F,E_r)$ and $\delta_r=\#\{\alpha: 0<\operatorname{ord}_\alpha E_r\le\operatorname{ord}_\alpha F\}$,

$$\deg D_r-\deg\gcd(D_r,D_{r-1})=\delta_r.$$

Hence $D_r\mid D_{r-1}$ exactly when $\delta_r=0$. A compatibility identity between adjacent
rungs — **not** a nesting theorem and not an induction. The same report proves root-factor deflation
and discriminant descent, and records the centroid-deletion obstruction: removing a simple centroid
root leaves a centred quotient whose top rung fails although the discriminant rung descends.

Verifier: 8,689 exact assertions.
