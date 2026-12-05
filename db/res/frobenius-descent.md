---
id: res/frobenius-descent
title: "Exact Frobenius degree descent: cone in degree qu ≅ cone in degree u"
kind: result
status: proved
tags: [proved, frobenius, descent, degree-invariance, char-p]
rel:
  - [uses, meth/frobenius-char-p]
refs: [ref/ghosh-2024-dimension]
links:
  - title: "von Bothmer et al."
    url: "https://arxiv.org/abs/math/0605090"
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Degree descent

For $q=p^e$ and $p\nmid u$, the normalized CA coefficient cone in degree $qu$ is **linearly
isomorphic** to the cone in degree $u$, with pure powers corresponding. Dimensions, emptiness of the
associated weighted projective schemes and the resultant regular-sequence assertions all transport.

Two consequences that matter:

* a characteristic-zero failure in degree $N$ forces a failure in degree $N/p^{v_p(N)}$ in
 characteristic $p$, for every $p\mid N$ — so a char-$p$ counterexample is never *evidence* for a
 char-0 one, it is evidence that the char-0 degree is divisible;
* the degree-invariance statement used in Ghosh's v4 is independently verified here.

Stronger than a prime-power test: it is a two-way reduction, not just "$p^k$ is settled".
