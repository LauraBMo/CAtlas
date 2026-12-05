---
id: ref/schaub-spivakovsky-2024-badprimes
title: "Schaub–Spivakovsky 2024: an explicit upper bound for bad primes"
kind: reference
status: partial
tags: [bad-primes, resultants, bound, char-p]
rel:
  - [uses, meth/frobenius-char-p]
refs: []
url: "https://arxiv.org/abs/2411.13967"
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Bad primes, bounded

D. Schaub, M. Spivakovsky, *A description of and an upper bound on the set of bad primes in the study
of the Casas-Alvero Conjecture*, arXiv:2411.13967 (Nov 2024); journal version in *Research in the
Mathematical Sciences* (2024), doi:10.1007/s40687-024-00444-z.

Strategy made explicit: prove CA in a small degree $n$, compile the **bad primes** for $n$ (those $p$
with CA false in degree $n$ over characteristic $p$), then deduce CA for all $np^\ell$ with $p$ good
for $n$. The paper describes the bad-prime set in any degree and proves that, if CA holds in degree
$n$, the bad primes are bounded by

$$\binom{\tfrac{n^2-n}{2}}{n-2}!\prod_{i=1}^{n-1}\binom{i+n-2}{n-2}^{\binom{d-i+n-2}{n-2}}.$$

Why it matters here: it is the sharpest published statement of the **good-prime lift** the project
uses everywhere, and it says the lift is a finite check in principle — with a bound far beyond
computability, which is why this project uses single-prime certificates instead of enumerating bad
primes.

**Provenance.** arXiv API abstract read 2026-12-02 (title, authors, bound). Journal venue from a
citing reference list; journal paper not read.
