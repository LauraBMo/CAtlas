---
id: fam/word-staircase-four-label
title: "Four-label staircase a=(X^{n−4},Y,Z,0): uniform PH+IA"
kind: family
status: partial
tags: [words, ph-ia, staircase, four-label]
characteristic: 0
rel:
  - [part_of, fam/word-universe]
  - [settled_by, res/staircase-minor]
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# The staircase

$a=(X^{n-4},Y,Z,0)$, $n\ge5$, $r=n-4$, $N=n-2$. Shear $v_0=v+Zu$ to get coprime leading monomials
$Z^r$, $Y^{r+1}$, box basis $0\le b\le r$, $0\le c<r$, $D=r(r+1)$; then

$$G=g+(Y+Z)v+YZ\,u=-C_2(X-Z)^N+(n-1)X^N+C_3(X-3Z)(X-Y)^{N-1},$$

and for a prime with $p\mid C_2,C_3$, $p\nmid n-1$ the critical matrix is $(n-1)I_D$, with an
integral Macaulay row selection at degree $3r+1$ whose residue is $\varepsilon_n(n-1)^D$.

Verifier plus independent audit pass for $n=5,\dots,16$. Scope: every actual staircase word — not
universal IA.
