---
id: fam/n35-centred-5-term
title: "Degree 35, centred, exactly five nonzero terms (40,920 supports)"
kind: family
status: excluded
tags: [n35, support, sparse, centred, p-adic]
degree: 35
characteristic: 0
rel:
  - [part_of, strat/n35]
  - [part_of, fam/n35-support-5-term]
  - [settled_by, res/ca35-five-term]
  - [distinct_from, fam/n35-5-term-2-witness, "different theorem: this one fixes the centred support and allows all witness patterns; the other fixes at-most-two-nonzero-roots and allows every support. Neither implies the other as a statement, although both are true."]
refs: [ref/marashdeh-2026, ref/schaub-spivakovsky-2024-badprimes]
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Degree 35, centred five-term supports

$f=x^{35}+a_jx^j+a_lx^l+a_mx^m+a_rx^r$ with $33\ge j>l>m>r\ge1$ and all four coefficients
nonzero. All $\binom{33}{4}=40\,920$ supports excluded, all four-witness choices and all collision
patterns included.

The completed split is $40\,424$ (zero-binomial lemma) $+476$ (constant-Hasse/monomial, $p=7$)
$+16$ (two-variable gcd 1 with Bézout cofactors, $p=7$) $+4$ (routed to $p=3,5$). There are no
unresolved supports.

**Ledger hazard.** an earlier audit's "496 remaining supports" and an audit's "493 remaining of the
1+1+1+1 shape" are coverage statements of those partial audits. They are superseded by this map;
do not quote them as the open set.
