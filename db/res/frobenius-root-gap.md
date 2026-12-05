---
id: res/frobenius-root-gap
title: "Frobenius root gap: a necessary bound on the number of selected labels"
kind: result
status: proved
tags: [frobenius, necessary-condition, sharp]
rel: []
refs: [ref/von-bothmer-2006]
links:
  - title: "von Bothmer et al."
    url: "https://arxiv.org/abs/math/0605090"
support: text
created: 2026-12-02
updated: 2026-12-02
---

# The root gap

For $n=qu$, the number of selected labels satisfies the necessary bound $w\le B_p(n)=\min(u,n-q)$;
the bound is sharp, and the sufficiency side holds when $w>B_p(n)$ and all immediate
deletion/collision faces are Artinian over $\mathbb F_p$.

Concrete instances: $n=12$, $p=2$, word $(1,2,3,0^8)$, length 720; $n=20$, $p=5$, word
$(1,2,3,4,0^{15})$, length 73,440.

What is missing is exactly of the same kind as elsewhere: a Frobenius place-selection lemma
controlling the prime divisors of the discriminant $D_a$, and a residual-core theorem for
$w\le B_p(n)$.
