---
id: res/nonbinary-open-three-simple-resultant
title: "A uniform resultant excludes the open three-simple nonbinary words"
kind: result
status: proved
tags: [nonbinary, configuration-open, resultants, uniform-family]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, meth/associated-prime-avoidance]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# Zero-row reduction and a positive shifted resultant

Configuration openness gives exact zero multiplicity at least $n-3$, because the Hasse gap at any
smaller zero multiplicity would be a nonzero product. Degree counting then leaves no residual roots:
$G=X^{n-3}(X-a)(X-b)(X-c)$. After using the original selected-row equations to replace
$c=(n-1)a-b$, the two cleared remaining rows are genuine polynomials $B,C$. Their resultant is
$$\frac{a^4(n-3)^2(n-2)(n-1)\Phi(n)}{144},$$
and $\Phi(m+4)$ has strictly positive coefficients. Thus no characteristic-zero associated prime
with these data contains the last form.

The argument works on the actual associated residue field rather than on a one-dimensional binary
line. It retains declared degrees and does not split the selected roots. At $n=6$ the scalar is
$2\,5\,266587a^4$; a genuine bad nonreduced associated line over $\mathbb F_{266587}$ marks only
the modular boundary. A good-prime fixed-word minor and an explicit avoidance example over a
transcendental extension are independent controls, not a claim that arbitrary associated fields are
number fields.
