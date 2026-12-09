---
id: res/h6-two-ended-derivative-location
title: "Two-ended Taylor envelopes locate all intermediate h=6 derivative roots"
kind: result
status: proved
tags: [h6, taylor-envelope, derivative-location, compensated-pairs]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/h6-moment-obstruction]
  - [uses, res/h6-two-cubic-moment-family]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Coefficientwise gates, without a sharp Rolle chain

The moments give $R$'s weighted elementary coefficients as $\binom Mj$ for $j\le5$ and
$\binom M6-E$ at $j=6$. Since $\Psi(1+u)=u^bR(u)$, nonnegative coefficients of $R$ prevent every
intermediate derivative root $t>1$. The final derivative is proportional to $t^6-\gamma^6$, so
$\gamma\le1$ and $E\le\binom M6$.

The reflected polynomial has the exact form
$$\mathcal T_-(z)=z^k(z+r)^b\widetilde q_{r,A,P}(z)^m\widetilde q_{r,B,Q}(z)^n,$$
where $\widetilde q(r,z)=q(r+z)$. Nonnegative coefficients prevent roots $t<-s$ and give
$\gamma\le s$. Stable pairs have nonnegative coefficients directly; compensated pairs use
$$(u+r)(u^2+Au+P),\qquad(z+r)\widetilde q(z),$$
with explicit nonnegative-coefficient hypotheses and linear-factor allocation counts. No equality
of Rolle counts is assumed.

For the whole two-cubic family, the literal positive factorizations
$$R=(u^2+3u+3)^v((u+1)^3+\rho)^\ell,$$
$$\mathcal T_-=z^\ell((z+c)^3+1)^v(z^2+3cz+3c^2)^\ell$$
prove that every real root of every nonzero intermediate derivative lies in $[-c,1]$, despite
unbounded Rolle slack. Independent exact constructors checked six controls, 504 derivative sweeps
and 19,128 coefficients. Non-envelope asymmetric data and original associated configurations are
not thereby classified.
