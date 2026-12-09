---
id: res/general-n-positive-reduced-blocks
title: "Positive all-N reduced blocks and the stable-cofactor induction obstruction"
kind: result
status: proved
tags: [general-n, positive-blocks, resultant-reduction, induction-obstruction]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/n11-simple-terminal-resultant]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Positive alternating blocks, exact leading powers, and a bounded induction no-go

A reversed normalized simple-terminal block satisfies
$$T_N=\left(a+b+\frac N2\right)Q_{N+1}+V_N.$$
Because $\deg T_N=N+1$ and $\deg V_N=N$ for $N\ge1$, root-product computation gives
$$\operatorname{Res}(Q_{N+1},T_N)=(N+1)!\operatorname{Res}(Q_{N+1},V_N).$$
The two leading-coefficient powers are explicitly retained. The $N=0$ exception is separately
proved: $V_0=b+a(a+b)=a^2+ab+b$, not $a^2+ab+b+1$.

The normalized block $W_N(y)=(-1)^NV_N(-y)$ has closed positive weights
$$H_{N,r}=r(a+b)+\binom{N+1}{2}-\binom{N-r+1}{2},\qquad
L_{N,r}=(N-r+1)b+\binom{N-r+1}{2},$$
with $H_{N,0}=0$ and $H_{N,r+1}-H_{N,r}=a+b+N-r$. Hence every nonzero $(a,b,y)$-coefficient of
$W_N$ is strictly positive. This does **not** turn the Sylvester determinant into a permanent or
prove all-$N$ nonvanishing.

At $N=11$, independent reduced SymPy and Sage/Singular $23\times23$ matrices give the same
1,820 strictly positive coefficients and 247 primitive coefficients, agreeing with $12!$ times the
direct full resultant. Exact Euclidean division at $b=0$ gives a nonzero remainder of $P_{11}$
modulo $P_{10}$, so only the proposed stable-primitive-cofactor induction fails. That is a bounded
exact no-go, not a theorem that another induction is impossible or that IA/CA is close.
