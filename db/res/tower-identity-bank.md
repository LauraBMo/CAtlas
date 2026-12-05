---
id: res/tower-identity-bank
title: "Tower identity bank: diagonal-miss, coefficient-resultant bridge, slack theorem"
kind: result
status: proved
tags: [proved, tower, identities, slack, all-n]
rel: []
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# The identity bank

Eight exact identities for the backward tower $E_r(\beta)=f^{(n-r)}(\beta)/(n-r)!$, all machine
checked:

* root-local factorisation $E_r(a)=g_a(a)\,e_{n-m_a-r}(y^{(a)})$;
* **diagonal-miss lemma** — a root of multiplicity $m$ never serves the rung $r=n-m$;
* **coefficient-resultant bridge** $\operatorname{Res}(f,f^{(k)})=(k!)^n\operatorname{Res}(f,E_{n-k})$,
 the exact link between the coefficient resultants of Schaub–Spivakovsky/Ghosh and the tower;
* the Newton/centroid identity: the rungs served by the centroid form an initial segment of vanishing
 power sums;
* $E_r'=(n-r+1)E_{r-1}$.

Plus the **slack theorem** (a cross-rung statement for $k\ge2$ distinct roots with multiplicities) and
two uniform-in-$n$ exclusions (Theorem A of that report) which are not new — the report says so and
makes no priority claim.

The diagonal-miss lemma is the reason the project counts *distinct* witnesses per rung rather than
roots: a high-multiplicity root is invisible at exactly one rung, and that is where the sparse
arguments live.
