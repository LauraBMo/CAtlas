---
id: res/h6-inverse-adversarial-closed-forms
title: "Two-cubic slack, strict M=8 slacks, and the general N1 excess identity"
kind: result
status: proved
tags: [h6, inverse-resolvent, two-cubic, h24, first-coefficient]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/h6-two-cubic-moment-family]
  - [uses, res/h6-m8-repeated-pair-elimination]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Independent exact coefficient certificates

For the two-cubic $N=1+(\rho-1)t^3$ with $\rho>1$,
$$\binom{3\rho-1}{3}-(\rho-1)=\frac{9\rho(\rho-1)^2}{2}>0.$$
For $\rho<1$, $N_3<0$ and all comparators are positive; $\rho=1$ is rigid equality. Signed
coefficients therefore give no inverse-gate violation.

The exhaustive $H_{24}$ interval certificate has exactly two real roots and both are fully
realizable. Direct inverse recurrence and a literal $F$ constructor agree on all six moments,
both endpoints, every weighted node law and scalar octic, while exact Bernstein/Sturm intervals
prove every strict slack $N_j<j+1$ for $j=1,\ldots,5$ at both roots and under pair exchange.
An exploratory scalar observation about the second root and 571 floating search records are
not used as proof evidence.

Independently, for every normalized real-pair model,
$$K-6-N_1=\left(\frac{k}{w_{\min}}-1\right)r+
\left(\frac{m}{w_{\min}}-1\right)A+
\left(\frac{n}{w_{\min}}-1\right)B,$$
with no separate $b$ term. If $A,B\ge0$, the right side is nonnegative and $N_1\le K-6$
non-strictly. This is only the first-coefficient gate: $N_2,\ldots,N_5$, non-envelope asymmetric
weights $M\ge9$ and universal IA/PH/Hypothesis L/CA remain open.
