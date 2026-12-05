---
id: res/top4-mult233-resultants
title: "Eighty-one nonzero integer resultants close the (2,3,3) top-four class"
kind: result
status: proved
tags: [top-four, unit-pivots, 81-allocations, exact-resultants]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, meth/associated-prime-avoidance]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# Two unit pivots followed by two consistency equations

After scaling $d=1$ and writing $t=c/d$, the stripped shifted-Hasse coefficient at each centre is
$$E_{r,z}=p_{r,z}+A_zp_{r-1,z}+B_zp_{r-2,z},$$
where $A_z=\rho_1+2z$ and $B_z=\rho_2+\rho_1z+z^2$. Every first assigned row determines $\rho_1$
with unit coefficient, and every second determines $\rho_2$ with unit coefficient, with no division
by $t,t-1$, or a factorial.

Substitution leaves $S_3,S_4\in\mathbb Z[t]$ of degrees $3,4$. Each of the 81 resultants
$\operatorname{Res}_t(S_3,S_4)$ is a nonzero integer; the anchors for allocations $0000$ and $01tt$
are $-4233600$ and $45275688518175$. Fixed-degree Sylvester–adjugate identities specialize before
any degree drop and force a nonzero rational integer to vanish on every supposed bad configuration.

A local top-three survivor with irreducible nonreal residual quadratic shows exactly why the fourth
row matters: the full rank jumps from $2$ to $3$, while the deleted-constant-column rank stays $2$.
It is not an associated counterexample. Independent direct-Pascal and custom Bareiss computations
reproduced all 81 values and the complete raw forms.
