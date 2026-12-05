---
id: res/rational-multicell-transport
title: "Arbitrary-gap multi-cell positivity and its exact three-cell boundary"
kind: result
status: proved
tags: [bessel, multicell, positive-coefficients, mobius-transport]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, meth/associated-prime-avoidance]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# Complete contiguous supports after Möbius transport

With $u=\eta S$, collision-safe transport is exactly
$$\mathfrak B_w(S)=(1+u)^{\mu_z}\prod_a((1+u)^{h_a}+d_au^{h_a})^{m_a}.$$
A vanishing cell has $d_a=-1$ and positive contiguous support $[0,h_a-1]$. Each remaining rational
$d_a>-1$ cell has positive contiguous support $[0,h_a]$. Products therefore have positive rational
coefficients through $n-\mu_w$, while higher coefficients vanish. Positivity concerns rational
scalars, not an ordering imposed on the associated field.

For two equal-gap cells, vanishing at $w$ forces $c_v=-\eta^h$ and then
$d_o=m_v/m_o>0$. Clearing denominators gives integer-positive factors, including unequal
multiplicities. In the gap-two omitted-slot slice,
$$2m_o\eta^{-4}H_{n-4}G(w)=2m_o\binom n4-m_v(m_v+m_o)>0.$$
An exact three-cell local model shows why the positivity hypothesis cannot simply be dropped; it is
not promoted to associated or characteristic-zero counterexample status.
