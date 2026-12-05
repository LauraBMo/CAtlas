---
id: ref/schaub-spivakovsky-2025
title: "Schaub–Spivakovsky 2025: CA as a height statement, and non-membership for the top three resultants"
kind: reference
status: partial
tags: [height, resultants, ideal-theory, partial-result]
rel:
  - [uses, meth/resultant-dictionary]
refs: []
url: "https://doi.org/10.1216/jca.2025.17.199"
support: text
created: 2026-12-02
updated: 2026-12-02
---

# A note on the Casas-Alvero Conjecture

D. Schaub, M. Spivakovsky, *A note on the Casas-Alvero Conjecture*,
**J. Commutative Algebra 17** (2025), no. 2, 199–202, doi:10.1216/jca.2025.17.199 (arXiv:2312.08742,
v7 Feb 2025).

The reformulation that matters for this database: with $R_i=\operatorname{Res}(f,H_if)\in
K[a_1,\dots,a_{d-1}]$, **CA is equivalent to $\operatorname{ht}(R_1,\dots,R_{d-1})=d-1$** — a
regular-sequence statement about the resultants. This is the same statement as the project's
`res/hypothesis-l-resultant` at $q=n-2$, derived independently and in the literature.

Proved there: for $i\in\{d-3,d-2,d-1\}$,
$R_i\notin\sqrt{(R_1,\dots,\widehat{R_i},\dots,R_{d-1})}$ — very partial, but it is the only
published attack on the height statement that this project's PH/IA gate also needs.

Also relevant: the paper recalls that for a real-rooted $f$ every $H_if$ has only real roots
(Cor. 7), which is the classical fact behind `fam/real-rooted`.

**Provenance.** arXiv API abstract read 2026-12-02; journal data from the HAL/author record. The
paper was not read in full.
