---
id: res/general-zero-full-structural
title: "General-N reduced, boundary and compressed-top resultant identities"
kind: result
status: proved
tags: [general-n, resultant-identities, boundary-factor, pascal-factor]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/n13-zero-later-row-resultant]
  - [uses, res/general-n-positive-reduced-blocks]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Formal identities, not a positivity induction

With $d=N+1$, $\widehat R_N=Q'/d$ and $\widehat D_N=Q''/(2d)$ give a common full/zero reduced
block. Since $p_d(-y)=(-1)^dA_d$ and $Z_d=Q_d+(-1)^{d-1}P$,
$$Z_d(-y)=(-1)^d(d!A_d-P)$$
in both parities. The exact reduced scalar and orientation signs follow, without importing the
odd-$N$ doubled block.

At $a=0$,
$$\left.\mathfrak Z_d\right|_{a=0}
=(d!)^d\left(b+\frac{d-1}{2}\right)^d(b+1)_d^{d-1}\bigl((b+1)_d-d!\bigr),$$
which gives every $b^k$, $1\le k\le d(d+1)$, $d\ge2$, with positive coefficient. The top compressed
resultant $\Phi_d(a,C)$ satisfies $\Phi_d(a,a^d)=0$, hence $\Phi_d=(C-a^d)\Psi_d$. Therefore the
zero-row top component carries $(a+b)^d-a^d$, explaining the missing $(0,0)$ and pure-$a$ corners
uniformly. Full-top top nonvanishing follows from separability.

Independent computations checked $d\le6$ reduced identities, $d\le7$ boundaries, $d\le15$ compressed
tops and previous top/boundary maps. Interior and substituted-cofactor positivity remain open;
these algebraic identities are not exact-open Hasse exclusions or universal CA results.
