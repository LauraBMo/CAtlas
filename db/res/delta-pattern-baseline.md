---
id: res/delta-pattern-baseline
title: "The index baseline δ_k = Σ(μ_i+k−d)₊ and dimension r−1"
kind: result
status: proved
tags: [hanken, index, pattern, multiplicity, all-n]
characteristic: 0
rel:
  - [part_of, q/casas-alvero]
  - [uses, res/divided-hasse]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# The baseline pattern of a multiplicity partition

Fix a monic $f$ of degree $d$ with distinct roots $\alpha_i$ of multiplicities $\mu_i$, put
$T_k=\frac{k!}{d!}f^{(d-k)}$ and $\delta_k=\deg\gcd(f,T_k)$. Then, for every $1\le k<d$,

$$\delta_k=\sum_i(\mu_i+k-d)_+ \;+\; \sum_{i:\,\mu_i<d-k}\min(\mu_i,r_{i,k}),$$

where $r_{i,k}$ is the zero run of the elementary symmetric functions $e_k$ of the offset
multiset at $\alpha_i$. The first sum is the **baseline** $b(\lambda)$; the second is the
**accident** term. The baseline is the generic value, and

$$\dim\{\text{centred }f:\ \operatorname{partition}\lambda,\ \delta(f)=b(\lambda)\}=r-1,\qquad r=\#\text{distinct roots}.$$

The map $\lambda\mapsto b(\lambda)$ is injective: with $B_s=b_{d-s}$ one has
$B_{s-1}-B_s=\#\{i:\mu_i\ge s\}$, the conjugate partition.

## What this gives and what it does not

It gives the exact generic pattern of every multiplicity stratum, the dimension of every
exact-baseline stratum, and the statement that accidents can only *raise* $\delta$ above
$b(\lambda)$. It gives the sharp cell $\delta=(0,0,0,0,2)$ at $d=6$ with dimension 3, realised by
every polynomial of partition $(2,2,1,1)$ — the cell that a full elimination had failed to decide.

It does **not** decide any all-positive pattern: $\delta_k\ge1$ for all $k$ is the Casas–Alvero
hypothesis itself, and the baseline of every off-line partition has at least one forced zero (for a
constant partition it is provable, and for $d\le6$ it is verified by enumeration). The accidents
are what make the difference, and they are not classified.
