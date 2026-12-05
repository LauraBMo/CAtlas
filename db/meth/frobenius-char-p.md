---
id: meth/frobenius-char-p
title: "Frobenius and good primes: char-p as a tool, never as evidence"
kind: method
status: active
tags: [frobenius, valuations, lucas, good-primes]
rel:
  - [uses, res/frobenius-root-gap]
  - [uses, res/lucas-dummy-minor]
refs: [ref/von-bothmer-2006, ref/marashdeh-2026, ref/chellali-salinier-2012, ref/draisma-de-jong-2011, ref/schaub-spivakovsky-2024-badprimes]
links:
  - title: "Draisma–de Jong reformulation (zbMATH)"
    url: "https://zbmath.org/?q=ti%3ACasas-Alvero"
  - title: "Bad primes, bounded"
    url: "https://arxiv.org/abs/2411.13967"
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Frobenius and good primes

Three distinct uses, which must not be conflated:

1. **Good-prime certificate.** A nonzero integral minor's residue at one prime proves the minor is
 nonzero over $\mathbb Q$. Legitimate, and the main lift mechanism for every modular certificate
 in `res/`.
2. **Bad-prime obstruction.** Rank loss mod $p$ forces $p^k$ into every maximal minor (for
 deficiency $k$). Legitimate as a *lower bound* on bad primes, and the reason p-adic residue
 fields — not just $\mathbb F_p$ — are needed: $(R/\mathfrak m^2)\not\cong\mathbb Z/p^2$ in general.
 A $p$-adic residue-field point can be a proper extension of $\mathbb F_p$.
3. **Frobenius descent as a theorem.** $p\mid n$ and CA forces $f=g(x^p)$; Lucas vanishing
 $\binom nd\equiv0 \pmod p$ kills coefficients; the root-gap bound $w\le B_p(n)$.

**Rule of the project.** A modular rank loss or a modular point is never evidence for the
characteristic-zero statement, and a nonzero modular resultant is never a nonzero resultant —
see the leading-coefficient trap in [[strat/prime-power]].
