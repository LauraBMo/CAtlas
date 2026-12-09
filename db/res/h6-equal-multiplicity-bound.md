---
id: res/h6-equal-multiplicity-bound
title: "Equal-five-multiplicity h=6 exclusion by a strict binomial product bound"
kind: result
status: proved
tags: [h6, equal-multiplicities, newton-identities, binomial-comparison]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/h6-moment-obstruction]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Newton/binomial elimination and a clean comparison

In the genuine higher-row branch with five equal noncollision weights $c$, let $K=M/c=5+b/c$.
The moment equations give $m_j=M$ for $j\le5$, while Newton recurrence yields
$$E=c\binom K6=\frac b6\binom K5,\qquad M=cK,\quad b=c(K-5).$$
The exact product identity is
$$720\left(\binom M6-E\right)
=M\left[\prod_{j=1}^5(M-j)-\prod_{j=1}^5(K-j)\right].$$
For $c\ge1$, $M-j\ge K-j>0$ holds in every factor, so
$$E=c\binom K6\le\binom M6,$$
strictly whenever $c>1$. The original model has $N=M+a$, so $\binom N6>\binom M6$, which is
incompatible with $E=\binom N6$. All operations are rational in $K$, with no residual splitting or
node-reality assumption.

The only Hasse-gap case is $a=c=1$, independently nonzero. Truncated-binomial simple nodes give exact
equality $E=\binom M6$ for every integer $M\ge6$, so the bound is sharp. These are local models only,
not original or associated counterexamples. Arbitrary unequal weights and $h\ge7$ remain open; general
weight positivity is a separate obligation.
