---
id: q/casas-alvero
title: "Is the Casas–Alvero conjecture open? (status as of 2026-12-02)"
kind: question
status: open
tags: [status, conjecture, meta]
rel:
  - [uses, ref/ghosh-2025-conditional]
  - [uses, ref/formal-conjectures]
  - [uses, ref/casas-alvero-2001]
refs: [ref/casas-alvero-2001, ref/ghosh-2025-conditional, ref/formal-conjectures, ref/chellali-salinier-2012, ref/draisma-de-jong-2011, ref/de-frutos-2013-thesis]
links:
  - title: "Wikipedia"
    url: "https://en.wikipedia.org/wiki/Casas-Alvero_conjecture"
  - title: "MathOverflow question 27851"
    url: "https://mathoverflow.net/questions/27851"
  - title: "Lean statement, marked research open"
    url: "https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CasasAlvero.lean"
  - title: "zbMATH literature search"
    url: "https://zbmath.org/?q=ti%3ACasas-Alvero"
support: text
created: 2026-12-02
updated: 2026-12-02
evidence: []
---

# Status of the conjecture

**Statement.** Monic $f\in K[x]$, $\operatorname{char}K=0$, degree $d\ge2$: if $\gcd(f,H_kf)\ne1$ for
every $1\le k\le d-1$ then $f=(x-\alpha)^d$ for some $\alpha\in K$.

**Open — with a conditional claim on the shelf.** The most recent arXiv version of the main claimed
proof (Ghosh, arXiv:2501.09272v3, 10 Nov 2026) is titled *A conditional proof*; its hypothesis is a
uniform local Łojasiewicz estimate proved only on compact subsets. The parallel claim of an
unconditional proof (v1/v2) was weakened in v3. `google-deepmind/formal-conjectures` still tags
`casas_alvero_conjecture` as `research open`.

**Settled degrees.** $d\le8$; $d=p^k$ and $2p^k$; $d=12$; several $mp^k$ families with explicit bad
prime sets. Smallest open degree: **20**. Then 24, 28, 30, 35, 36, 40, …

**What this database adds.** Exact exclusions in degrees 20, 24, 35 (see the stratum cards) and the
PH/IA reduction. No proof and no characteristic-zero counterexample — see
[[plan/attack-plan]] for where the next honest step is, and [[res/universal-ia-gate]] for why the
remaining gap is a nonvanishing statement rather than a missing idea.
