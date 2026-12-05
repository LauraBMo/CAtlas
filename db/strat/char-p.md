---
id: strat/char-p
title: "Positive characteristic — CA is false in general"
kind: stratum
status: closed
tags: [characteristic-p, counterexample, frobenius]
rel:
  - [part_of, q/casas-alvero]
refs: [ref/draisma-de-jong-2011, ref/von-bothmer-2006, ref/formal-conjectures]
links:
  - title: "Wikipedia: positive characteristic counterexample"
    url: "https://en.wikipedia.org/wiki/Casas-Alvero_conjecture"
  - title: "Lean: formalised X^(p+1) − X^p"
    url: "https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CasasAlvero.lean"
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Positive characteristic

The conjecture is a characteristic-zero statement and fails badly in characteristic $p$:

* degree $p+1$: $X^{p+1}-X^p$ is CA and not a power (von Bothmer et al.; formalised in
 [[ref/formal-conjectures]]);
* degree 24 over an algebraically closed field of characteristic 2: a CA polynomial is
 $(x+u)^8(x+v)^{16}$ — so CA24 is false in char 2, with a complete classification;
* exactly 117 monic CA solutions over $\mathbb F_3$ in degree 24, of which 3 are pure powers;
* in degree $n$ with $p \mid n$, a monic CA polynomial holds iff $f = g(x^p)$ (Frobenius descent).

Char-$p$ results are used in this project **only** as tools (good primes, Frobenius gaps, Lucas
vanishing), never as evidence for the characteristic-zero claim. The one place a char-$p$
computation contradicted a published proof is recorded in [[res/massri-f7-counterexample]].
