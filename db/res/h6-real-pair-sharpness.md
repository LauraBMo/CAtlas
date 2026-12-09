---
id: res/h6-real-pair-sharpness
title: "Real-pair saturation at every M and the failure of the cubic improvement"
kind: result
status: proved
tags: [h6, saturation, sharpness, minimum-weight, countermodel]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/h6-simple-pair-rolle-bound]
  - [uses, res/h6-saturation-adversarial-controls]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Exact sharpness inside the real one-node/two-pair class

For every integer $M\ge6$, define
$$f_M=\sum_{j=0}^5(-1)^j\binom Mj t^{5-j},\qquad b=M-5,\qquad E=\binom M6.$$
Newton identities, both endpoints and the complete congruence
$t(t-1)f_M'\equiv6E\pmod{f_M}$ certify all moment and node equations. A repeated-root functional
contradiction proves $f_M$ squarefree; positive-weight variance and the three-real product sign then
force exactly one real node $r>1$ and two nonreal conjugate pairs. Thus
$$(b,k,m,n)=(M-5,1,1,1),\qquad E=\binom M6$$
is genuinely realized in the real-pair class for every $M$, strengthening the earlier abstract
saturation controls. No uniform strict improvement of the binomial bound is possible there, and no
model lifts to an original higher-row configuration because $M<N$ gives $\binom N6>\binom M6$.

With $w_{\min}$ the minimum node weight and $K=M/w_{\min}$, normalization gives the sufficient
sharper target $-F(0)\le\binom{K-1}{5}$, sharp at integer $K$ and open for general normalized data.
The candidate cubic improvement is false already at $M=7$: its saturation model has
$$48E=336>105=M(M-2)(M-4).$$
This is an exact local countermodel to that stronger estimate, not characteristic-zero associated D,
not a counterexample to the binomial inequality, and not an asymmetric-weight closure.
