---
id: fam/support-3-term
title: "All n: at most three nonzero terms"
kind: family
status: excluded
tags: [all-n, support, sparse, trinomial]
characteristic: 0
rel:
  - [part_of, q/casas-alvero]
  - [settled_by, res/trinomials]
refs: [ref/marashdeh-2026, ref/ipitchford-eight-term]
links:
  - title: "Descent-set obstruction"
    url: "https://arxiv.org/abs/2608.14726"
  - title: "Degree-20 sparsity candidate"
    url: "https://github.com/ipitchford/casas-alvero-eight-term"
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Three terms, every degree

Monic of degree $n\ge3$ with at most three nonzero terms ⇒ pure power. Uniform in $n$, no degree
restriction.

Together with Marashdeh's descent-set count (a counterexample needs at least four terms in centred
form, `ref/marashdeh-2026`) this is the sharp sparse boundary at the bottom: three terms is provably
dead for all $n$, four terms is dead at small $n$ (`res/trinomials` Theorem 4.1 covers four terms with
$f(0)=0$ for $4\le n\le8$) and open in general.
