---
id: res/three-roots
title: "At most three distinct roots: CA holds for every n"
kind: result
status: proved
tags: [proved, all-n, root-count, three-roots]
rel: []
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Three roots

**Theorem A** of an audit (Proposition 3.1): a monic $f\in\mathbb C[x]$ with at most three
distinct roots satisfies CA only if it is a pure power.

This is *not* a corollary of the $R\le4$ theorem: with three roots the multiplicity spread can be
arbitrarily large (e.g. $(n/3,n/3,n/3)$ has $n-m_{\max}\approx 2n/3$), so `res/r-le-4` says nothing.
It is the only complete all-$n$ statement in the project outside the sparse and prime-power families.

The same report proves three further families — $(n-3,1,1,1)$, $(n-4,2,1,1)$, and $(n-4,1^4)$ for all
$n\ge5$ (Theorem D) — which are now subsumed by `res/r-le-4`.
