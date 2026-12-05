---
id: fam/n24-support-5-term
title: "Degree 24, at most five nonzero monomials"
kind: family
status: excluded
tags: [n24, support, sparse]
degree: 24
characteristic: 0
rel:
  - [part_of, strat/n24]
  - [settled_by, res/n24-support-5]
refs: [ref/giraudin-2026-recycled, ref/marashdeh-2026]
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Degree 24, ≤5 monomials

12,950 non-pure support possibilities with two through five monomials, all excluded exactly.

**Scope.** Ordinary monomial basis, monic, degree 24, at most five nonzero coefficients including the
leading one. The count 12,950 is the number of supports with 2–5 terms, so the exclusion is complete
for that range. Six or more terms is open (`fam/n24-support-strata` records what is known there).

Exact elimination over each support: normalise at a root of least $p$-adic valuation, form the
residual system, and exhibit one nonvanishing Macaulay minor per chart — the method in
`meth/self-contained-elimination`.
