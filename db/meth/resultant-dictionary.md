---
id: meth/resultant-dictionary
title: "Resultant dictionary: CA is a zero-dimensional resultant locus"
kind: method
status: limited
tags: [resultants, hasse, reformulation, char-0]
rel:
  - [blocked_by, res/hypothesis-l-resultant]
refs: [ref/castryck-2012, ref/ghosh-2024-dimension, ref/primer-resultants-2026, ref/schaub-spivakovsky-2025]
links:
  - title: "Castryck–Laterveer–Ounaïes"
    url: "https://arxiv.org/abs/1208.5404"
  - title: "A primer on resultants (2026)"
    url: "https://doi.org/10.1007/s44425-026-00047-6"
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Resultant dictionary

For monic $f$ of degree $n$ and $H_k f = f^{(k)}/k!$, the condition $\gcd(f,H_kf)\neq1$ is
equivalent to $\operatorname{Res}_x(f,H_kf)=0$. So CA is the statement that
$(a_1,\dots,a_{n-1})$ lies on $V(R_1,\dots,R_{n-1})$.

This is a **faithful reformulation, not a shortcut**: writing $R_k=0$ restates the hypothesis and
does not by itself reduce the problem. It does two useful things: it turns each rung into one
integer polynomial (so a single good prime can refute a candidate chart), and it makes the
uniform-in-$n$ question a question about a specific resultant family — which is exactly
[[q/hypothesis-l]].

**Trap that cost this project time.** `gcd(f,f')` alone is not enough: CA allows a *different*
root for each $k$, so the right object is the whole ladder $R_1,\dots,R_{n-1}$, not the first rung.
