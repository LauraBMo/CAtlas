---
id: strat/prime-power
title: "Degrees p^k and 2p^k — closed in characteristic zero"
kind: stratum
status: closed
tags: [degree, closed, p-adic]
rel:
  - [part_of, q/casas-alvero]
refs: [ref/chellali-salinier-2012, ref/schaub-spivakovsky-2024-badprimes]
links:
  - title: "von Bothmer et al., arXiv"
    url: "https://arxiv.org/abs/math/0605090"
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Degrees $p^k$, $2p^k$

Proved over characteristic zero by Graf von Bothmer–Labs–Schicho–van de Woestijne (2007). The
method is $p$-adic: reduce the coefficient support modulo a well-chosen prime and count.

This is the origin of the project's Frobenius/valuation line ([[meth/frobenius-char-p]]), and the
reason degrees 21, 22, 28, 30 … are not all equally hard: $21 = 3\cdot 7$ is reachable from the
$mp^k$ extensions, 28 and 30 are not prime powers but fall to small-factor families.

**Caution recorded from the project's history.** A nonzero modular resultant is *not* a
characteristic-zero nonvanishing certificate; leading coefficients must be audited per chart.
The counterexample on record: $g=(32003\cdot32009\cdot32027\cdot32029)x+1$ is primitive with unit
gcd against $g^2$ at each of those primes, yet $g \mid g^2$ over $\mathbb Q$.
