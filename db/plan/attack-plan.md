---
id: plan/attack-plan
title: "Attack plan: where a counterexample could still be, and in what order to look"
kind: plan
status: draft
tags: [plan, priorities, primes, dimensions, meta]
rel:
  - [uses, res/universal-ia-gate]
  - [attacks, q/n20-seven-roots]
  - [attacks, fam/n35-six-terms]
  - [attacks, fam/word-y4-block]
  - [attacks, q/universal-ia]
  - [attacks, q/n24-six-roots]
  - [uses, res/numerical-is-not-a-theorem]
refs: [ref/marashdeh-2026, ref/ghosh-2025-conditional]
support: text
created: 2026-12-02
updated: 2026-12-02
evidence: []
---

# Attack plan

Written to be argued with. Every claim below links to a card that carries its evidence, so the plan
can be revised by editing cards rather than by rewriting prose.

## 1. Shape of the problem after everything settled so far

A counterexample must have (Marashdeh's descent-set count, [[ref/marashdeh-2026]]):

* at least three *recycled* roots — different rungs witnessed by the same root;
* at least four terms in centred normal form.

On the project's side, the all-$n$ theorem [[res/r-le-4]] says a counterexample needs
$n-m_{\max}\ge5$. Combining the two: the object to hunt is a polynomial that is **sparse (≥4 centred
terms), has no root of multiplicity ≥ n−4, and recycles roots across rungs**. That is a much narrower
description than "a non-pure-power CA polynomial", and it is what the ranked list below pursues.

## 2. The five axes, and what each has left

| axis | settled | what is left |
|---|---|---|
| degree | ≤8, $p^k$, $2p^k$, 12, and 20/24/35 strata | 20 (≥7 roots), 24 (six roots w/ mult ≥6), 28, 30, 35 (≥6 terms), 36, … |
| sparsity | ≤5 terms in degrees 20, 24, 35; ≤4 centred terms in 35 | 6 terms at 35; 7+ terms at 20/24 |
| witness shape | 1, 2 roots (all supports, n=35); 2+1+1 (n=35) | 1+1+1+1 by a method that is not the full support sweep; ≥3 recycled roots in general |
| words (PH/IA) | staircase, Lucas-dummy, SVC, repeated terminals, two labels, $t$-family | $Y^4$ block; $n=10,w=5$ full-face; universal IA |
| characteristic | $p^k$, $2p^k$; char-2 degree 24 classified; bad-prime lists | nothing needed for CA itself — char $p$ is a tool, not a target |

## 3. Ranked next moves

1. **Degree 20, seven distinct roots** ([[q/n20-seven-roots]]). Finite: multiplicities are bounded by
 10, so the pattern list is finite and the six-root pipeline (charts → residual systems → integer
 Macaulay determinant → good prime) applies unchanged. Cost: roughly 2–5× the six-root run.
 Expected outcome: another fixed-degree exclusion, no light on the general conjecture. This is the
 safest way to buy another data point for the "sparse + high multiplicity" heuristic.
2. **The $Y^4$ block** ([[fam/word-y4-block]]). Smallest explicit word-shape outside every proved
 theorem. Compute the full critical matrix for small $n$ ($n\le8$) and look for the structural
 reason the box basis stops — the box closes for $Z^r,Y^{r+1}$ and for $Y^3$, and something changes
 at $Y^4$.
3. **Universal IA by one chart** ([[q/universal-ia]]). The four closure routes are on record; three of
 them (minor, terminal unit, $C_a$) are *the same* nonvanishing in different coordinates. The one
 genuinely different route is (A) associated-prime avoidance done structurally, i.e. proving that
 the recycled-root incidence forces a nonzero residue rather than checking a matrix. Attack by
 trying to *falsify* it first: search for a word where $g_a\in\mathfrak p$ for a minimal prime, using
 the bad-fibre inventory ([[res/p31-deep-bad-fibre]], [[res/n10-w5-full-face]]) as seeds. A clean
 family of failures would tell us what the missing hypothesis is.
4. **Six terms at degree 35** ([[fam/n35-six-terms]]). 237,336 supports — not feasible by enumeration at
 the current design. Only worth starting if (3) produces a support-uniform criterion. Otherwise it
 is a cost sink; say so now rather than after a month of compute.
5. **Repair or refute Hypothesis L** ([[q/hypothesis-l]]). Different objective from CA: it would fix a
 conditional literature proof. Cheapest concrete experiment: compute
 $\operatorname{Res}_{q,q-1,\dots,1}$ for $q=n-2$ at $n=5,\dots,8$ and see whether the pattern of
 bad primes stabilises. Low probability of a theorem; high value if it works, because it is a
 publishable repair either way.

## 4. Primes: what they are good for, and the traps

Primes are a *certification device*, not a search space.

* **Lifting a positive result:** one good prime with a nonzero residue proves the integer is nonzero
 ([[res/ca35-five-term]] uses this everywhere).
* **Bad-prime structure is real, not noise:** $p=37$ rank 41 vs $p=5$ rank 42 on the same $n=10$
 system; $p=31$ vs $p=1009$ critical ranks 2599/2600; an $n=20$ word with a 1,275-row minor of
 residue 39 at $p=43$ after rank loss at eleven smaller primes. A "random large prime" strategy will
 miss these.
* **Trap 1 — leading coefficients.** A prime dividing a chart's leading coefficient fakes a unit
 gcd. The recorded counterexample is
 $g=(32003\cdot32009\cdot32027\cdot32029)x+1$: primitive, coprime to $g^2$ at each of those primes,
 yet $g\mid g^2$ over $\mathbb Q$.
* **Trap 2 — residue fields.** $R/\mathfrak m^2\not\cong\mathbb Z/p^2$ in general, and the residue
 field can be a proper extension of $\mathbb F_p$. A point over $\mathbb F_{p^k}$ is not a point over
 $\mathbb F_p$; counting points mod one prime is not counting solutions.
* **Trap 3 — a bad modular point need not be singular.** $F_1=x(x-z)$, $F_2=x+pz$ has
 $\operatorname{Res}=p(p+1)$ with a *reduced* maximal-rank point at $(0{:}1)$. Rank is not the whole
 story.

## 5. Do not repeat

Raw resultant blow-up without a universal certificate; finite mod-$p$ or finite-degree checks offered
as uniform proofs; sample integer-root checks as a proof; real-root sign/Sturm arguments over complex
root sets; converting a rung-by-rung transport failure into "no global induction exists"; restarting
a completed finite scan ($n\le9$, $n=10$ with $w=4$); re-deriving the Sylvester/product
normalisations (they are done: [[res/terminal-residue-shear]]).

## 6. Open decisions for the project owner

* **Tooling.** The earlier request mentioned *HomotopyContinuation.jl* plus "Henkel algnum"; the second
 term was never resolved and no search found it. If it means a numerical algebraic-geometry package,
 the certified path in [[meth/homotopy-continuation]] is the one to evaluate before spending compute.
* **Target.** Between "another fixed-degree exclusion" (move 1) and "the universal gate" (move 3),
 the first buys certainty and the second is the only route to the conjecture. Both are honest; they
 are not equally interesting.
