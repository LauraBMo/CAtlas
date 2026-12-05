---
id: res/r-le-4
title: "Root multiplicity ≥ n−4 forces a pure power"
kind: result
status: proved
tags: [proved, all-n, multiplicity, char-0]
rel:
  - [uses, res/tower-identity-bank]
refs: [ref/casas-alvero-2001]
links:
  - title: "Formal Conjectures: the general statement"
    url: "https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CasasAlvero.lean"
support: code
evidence:
  - path: checks/r-le-4/verify.py
    cmd: "cd checks/r-le-4 && ./run.sh"
    status: pass
created: 2026-12-02
updated: 2026-12-02
---

# $R\le4$: multiplicity at least $n-4$ ⇒ pure power

**Theorem.** A monic $f\in\mathbb C[x]$ of degree $n$ with $\deg\gcd(f,f^{(k)})>0$ for all
$1\le k\le n-1$ and a root of multiplicity $\ge n-4$ is $(x-a)^n$. Equivalently, a counterexample
must satisfy $n-m_{\max}\ge5$.

This is the strongest complete *all-$n$* statement the project owns. It is a special case, not CA.
The proof is standalone in `results/r-le-4-proof/proof.md`; the verifier is exact
integer/rational and reports 69/69 checks. Three norms in the $(n-4,2,1,1)$ Case B2 and several
displayed constants were repaired in an earlier version — no obsolete copy is kept.

The Lean core ([[res/lean-core]]) formalises the backward-tower core and small-root cases only.

**Consequence used downstream.** Every stratum with $n-m_{\max}\le4$ is closed for all $n$; the
project's open work therefore starts at multiplicity spread $\ge 5$.
