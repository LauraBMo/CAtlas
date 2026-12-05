---
id: res/run-pinning
title: "Run-pinning: the $(n,1^j)$ maximal run is excluded"
kind: result
status: proved
tags: [runs, flat-pattern, pinning, enestrom-kakeya]
rel: []
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Run-pinning

If a local generating polynomial satisfies
$(1+\alpha u)^n\sum_{q=0}^{\nu}\sigma_qu^q\equiv1\pmod{u^{\nu+1}}$, then
$\sigma_q=(-1)^q\binom{n+q-1}{q}\alpha^q$ and its next coefficient is nonzero. This settles the
older triangular-rigidity conjecture for all $j$.

Consequence for flat patterns: in $(n,1^j)$ with the simple centroid serving the maximal top run,
pinning gives an explicit $f$ with $f^{(n)}=c(x^j-n/(n+j))$, and Eneström–Kakeya modulus separation
makes $f$ and $f^{(n)}$ coprime. That proves **one configuration per $(n,j)$**, not the whole flat
pattern — the other configurations are still open.
