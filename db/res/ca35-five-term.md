---
id: res/ca35-five-term
title: "Degree 35, at most five terms: every centered support excluded (40,920/40,920)"
kind: result
status: proved
tags: [proved, degree-35, support, sparse, p-adic]
degree: 35
rel: []
refs: [ref/marashdeh-2026]
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Degree 35: the complete five-term map

**Theorem.** Every $f=x^{35}+a_jx^j+a_lx^l+a_mx^m+a_rx^r$ with
$33\ge j>l>m>r\ge1$ and $a_ja_la_ma_r\neq0$ fails CA over any algebraically closed
characteristic-zero field. All four-witness choices and all collision patterns included:
$40\,920 = \binom{33}{4}$ supports.

Method (exact, no numerical or finite-field-only step): normalise at a root of least $p$-adic
valuation to make $g$ monic with integral coefficients and $g(1)=0$; then the nonempty unit set $U$
of coefficients must satisfy $S_U=0$, $R_{U,s}=\operatorname{Res}(F_U,H_sF_U)=0$ for $s\in U$, and
$\prod_{U}A_s\neq0$, over the residue field of $\overline{\mathbb Q}_p$ — arbitrary finite
extensions allowed. Split: $40\,424$ supports by the zero-binomial lemma, $476$ by constant-Hasse
or nonzero-monomial obstructions at $p=7$, $16$ by two-variable gcd-1 at $p=7$ with Bézout
cofactors, $4$ hard supports routed to $p=3$ or $p=5$ (e.g. $(30,28,21,1)$ has admissible residue
points $(2,4),(4,2)$ at $p=7$ — those are excluded at $p=5$).

**Corollary for the ordinary basis.** Translating to the centred normal form preserves CA and
keeps at most five terms, and $\le4$ terms is [[res/n35-centred-4-term]]. Hence *every* degree-35
polynomial with at most five nonzero monomials is excluded.

**Do not read the "496 residual supports" ledger as the open set.** The 496-list in
an audit is the residue of a *partial* collision audit, not of the completed map above; the
2+1+1 certificate [[res/ca35-211-audit]] re-proves 2,976 of those rows independently. The completed
split $40424+476+16+4=40920$ is the whole support range.
