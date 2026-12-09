---
id: res/n11-fixed-zero-later-row
title: "The fixed degree-15 zero-later-row has nonzero integer resultant"
kind: result
status: proved
tags: [n11, zero-later-row, fixed-2-1, definite-resultant]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/n11-simple-terminal-resultant]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Exact alternative at $(2,1)$

Let
$$Z=(t+1)R(0)-tR'(0),\qquad T_{2,1}=11!f.$$
The zero order-three equation forces $Z=0$. The eleven reversed residual equations give
$$Z=u^{12}-2u^{11}+3u^{10}-4u^9+5u^8-6u^7+7u^6-8u^5+9u^4-10u^3+11u^2-12u-442,$$
while $T_{2,1}$ has leading coefficient $4071513600$. Direct subresultant and independent Sage
univariate ambiguity checks compute a huge definite nonzero integer resultant with no zero residue.
Therefore this precise zero-later-row at degree fifteen cannot occur on an exact-open associated
residue field in characteristic zero.

The statement is only for $(2,1)$. Arbitrary $(a,b)$ are not classified by this resultant; no modular
component or universal B/C/D conclusion is claimed. An independent algebraic local truncation model
makes the eleven shorter equations hold with the unassigned coefficient $Q_{12}$ nonzero, demonstrating
why that local model is not promoted to a normalized bad fibre.
