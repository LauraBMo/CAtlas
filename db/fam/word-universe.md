---
id: fam/word-universe
title: "All normalized words: the PH/IA universe"
kind: family
status: partial
tags: [words, ph-ia, ph, ia, reduction]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
refs: [ref/schaub-spivakovsky-2025, ref/schaub-spivakovsky-2024-badprimes]
links:
  - title: "Schaub–Spivakovsky: CA as a height statement"
    url: "https://arxiv.org/abs/2312.08742"
support: text
created: 2026-12-02
updated: 2026-12-02
---

# The word universe

A normalized increasing word $a=(a_1,\dots,a_w)$ with $m=n-1$, $s=w-1$, $r=n-w$ and the integral
recurrences

$$F_0=U_0=1,\quad F_d=-\sum_{h<d}\binom{n-h}{d-h}(-b_d)^{d-h}F_h,\quad U_d=F_d-\sum_{h\le s}e_h(y)U_{d-h}$$

turns CA at degree $n$ into: **PH** (the proper prefix $U_r,\dots,U_{m-2}$ is regular) and **IA**
($U_{m-1}$ is a nonzerodivisor on $S/P$). Two separate gates; a proof of one may not assume the
other.

Status per family is the **PH/IA** status, tagged `ph-ia`: `partial` here means "PH+IA proved for
every word in that sub-family", which is progress toward, not a proof of, CA.

The open part is not a technicality: see [[res/universal-ia-gate]] for why finite-free, trace,
Sylvester, centre-scaling and Abel routes all reduce to the same unproved nonvanishing.
