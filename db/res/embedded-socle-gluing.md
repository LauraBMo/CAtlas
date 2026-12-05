---
id: res/embedded-socle-gluing
title: "An embedded irrelevant socle defeats naive associated-component gluing"
kind: result
status: obstruction
tags: [embedded-prime, socle, gluing-countermodel, projective-tail]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/component-depth-decomposition]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# A sharp abstract graded countermodel

In $S=\mathbb Q[a,b,c,d]$, take
$$J=(b^2d^2+d^4,\ b^2c^2+a^2d^2+c^2d^2,\ b^4-b^2d^2-d^4),\qquad g=a.$$
Exact primary decompositions give $\operatorname{Ass}(S/J)=\{(b,d),(a,b,c,d)\}$. The only
non-irrelevant associated prime avoids $g$, but $h=abcd^5$ is nonzero modulo $J$ and has annihilator
$\mathfrak m$. Hence $g$ is a zerodivisor through the embedded irrelevant socle, despite avoiding
every non-irrelevant component.

The full-tail projective locus is $[0:0:1:0]$, whose prime $(a,b,d)$ is not associated to $S/J$.
Thus a full-tail point need not be associated to the prefix, and nonempty projective tail locus is
not itself an IA failure. Exact degree-eight row ranks $100<101$ and four explicit socle cofactor
identities independently certify nonzeroness and annihilation.

This is an abstract three-generator/four-variable model, not a literal F/U word or a Casas–Alvero
counterexample. It marks exactly the extra depth input needed by [[res/component-depth-decomposition]].
