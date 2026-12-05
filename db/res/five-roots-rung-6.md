---
id: res/five-roots-rung-6
title: "Five distinct roots with multiplicity spread exactly 6: excluded for all n≥8"
kind: result
status: proved
tags: [proved, all-n, five-roots, spread]
rel:
  - [uses, res/tower-identity-bank]
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Five roots, spread 6

**Theorem 1.** Let $f$ be monic of degree $n\ge8$ with exactly five distinct roots and
$n-m_{\max}=6$. Then $f$ fails CA. The only patterns in question are $(n-6,3,1,1,1)$ for $n\ge9$ and
$(n-6,2,2,1,1)$ for $n\ge8$, and neither satisfies CA.

Scope note carried over from the report: this is not a consequence of the literature bound "a
counterexample has at least five distinct roots" — it is an exclusion *at* five roots with a small
spread. It is complementary to `res/n20-five-root` (all five-root degree-20 polynomials) and to
`res/r-le-4` (spread ≤4).

Verifier: 30 cases, 5/5 groups pass.
