---
id: res/n11-fixed-31-zero-later-row
title: "The fixed degree-16 zero-later-row has nonzero integer resultant"
kind: result
status: proved
tags: [n11, zero-later-row, fixed-3-1, definite-resultant]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/n11-simple-terminal-resultant]
  - [distinct_from, res/n11-fixed-zero-later-row, "This uses the original H4 zero row at (3,1), not the H3 zero row at (2,1)."]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Exact alternative at $(3,1)$

The eleven reversed residual equations and the two genuine additional original rows give degree-12
polynomials $T,Z$ with
$$T=((3+1)u+1)\widehat R+u(u+1)\widehat D,\qquad Z=(t+1)R(0)-tR'(0),$$
where $H_4G(0)=-Z$ and $11!H_2G(t)=t^2T$. Their leading coefficients are $4550515200$ and $1$, so
neither drops degree and there is no projective-infinity escape. The coefficient $Q_{12}$ remains
an unassigned error term.

Exact SymPy subresultants, independent Sage direct weighted sums, a $24\times24$ Sylvester
determinant and a separate Sage resultant all produce
$$\operatorname{Res}_u(T,Z)=2^{96}3^{61}5^{35}7^{22}11^{12}13^{10}
 \cdot1429431930772895946859199866549\ne0.$$
Therefore this precise exact-open associated pattern cannot occur in characteristic zero. The
factorization is only an integer factorization, not a modular-component assertion.

The separately terminal-completed raw word $(1^{11},0,2,2,0)$ passes literal and Hessenberg
constructors, all fifteen Hasse rows by two methods and every declared gap. Its extra $H_3$ row is
at $y$, not at zero; it is a raw-word control, not an associated component or universal B claim.
Arbitrary parameters and every other unlisted assignment remain outside this result.
