---
id: res/quadratic-equal-block-resultants
title: "Quadratic resolvents close nine N=2 allocations and five arbitrary-block allocations"
kind: result
status: proved
tags: [quadratic-resolvent, companion-trace, shifted-signs, allocations]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, meth/associated-prime-avoidance]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# Companion traces avoid residual splitting

The top row determines $u=m\sigma$ at its assigned centre. After clearing coefficients in the lower
rows, the second top row and the two base equations are affine in $(q,1)$, with $q=R(0)\ne0$. Their
$2\times2$ minors therefore give two formal cubics whose resultant must vanish on every bad open
configuration. Companion traces supply residual first and second power sums without splitting $R$.

All nine $m=1$ resultants are nonzero for every integer $\nu\ge3$: seven entries have immediate
nonzero factors, and the two mixed-sign factors are handled by exact shifts at $\nu=N+3$ and by
separate values $\nu=3,4$ respectively. For arbitrary $m$, the five excluded allocations have
resultants whose expanded coefficients after $(m,\nu)=(M+1,N+3)$ all have one strict sign and whose
constants are nonzero. The coefficient counts are $173,119,177,140,133$.

The other four general-$m$ allocations are not signed away or inferred from finite scans. Independent
720-permutation Sylvester determinants, raw-word constructors, and literal original rows agree with
the stored symbolic certificates. No universal B, C, D, or closed nine-allocation arbitrary-$m$
claim follows.
