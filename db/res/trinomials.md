---
id: res/trinomials
title: "Every monic CA polynomial with at most three nonzero terms is x^n"
kind: result
status: proved
tags: [proved, all-n, support, trinomial]
rel: []
refs: [ref/marashdeh-2026, ref/ipitchford-eight-term]
links:
  - title: "Descent-set obstruction (two-element supports)"
    url: "https://arxiv.org/abs/2608.14726"
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Trinomials

**Theorem A** (an audit, version 2). Let $n\ge3$ and $f$ monic of degree $n$ with
$|\operatorname{supp}f|\le3$. If $f$ satisfies CA then $f=x^n$.

Four support types are treated, including the positive-support case $x^n+Ax^j+Bx^l$ with $n>j>l\ge1$
that version 1 missed — which is why the version number matters: the v1 statement was quoted in early
notes as if it covered all trinomials.

Supporting lemmas: the $0$-served-level counts (Lemma 2.1, corrected), the top-chain formula
(Lemma 2.2), and the top critical level as a binomial condition (Lemma 4.2), which also gives the
four-term case $f(0)=0$ for $4\le n\le8$ (Theorem 4.1).

**Literature boundary.** Marashdeh (`ref/marashdeh-2026`, Thm 5.9) proves the two-element case in
every characteristic; the three-term case is not in the published literature found on 2026-12-02.
`res/priority-audit` records the search and its scope. Do not describe this as new — describe it as
proved here with no prior source found.
