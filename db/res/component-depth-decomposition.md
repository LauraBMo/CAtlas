---
id: res/component-depth-decomposition
title: "IA is non-irrelevant component avoidance plus positive depth"
kind: result
status: proved
tags: [associated-primes, irrelevant-prime, socle, depth]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, meth/associated-prime-avoidance]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# The component/depth lemma

For a nonzero graded proper-prefix quotient $A=S/P$ and homogeneous terminal $g$ of positive degree,
let $\mathfrak m$ be the irrelevant ideal and put
$$\operatorname{BadAss}^+=\{\mathfrak p\in\operatorname{Ass}(A):g\in\mathfrak p,
\mathfrak p\ne\mathfrak m\}.$$
Then
$$g\text{ is a nonzerodivisor on }A\quad\Longleftrightarrow\quad
\operatorname{BadAss}^+=\varnothing\ \text{and}\ \mathfrak m\notin\operatorname{Ass}(A).$$
The second condition is equivalent to zero $\mathfrak m$-socle, or positive depth at $\mathfrak m$.
It is automatic for unary/binary polynomial or hypersurface prefixes and whenever PH supplies a
regular sequence.

Full projective root-freeness is stronger than component avoidance. The actual $s$ tail forms in $s$
variables would then have an $\mathfrak m$-primary ideal and be a regular sequence, proving both PH
and IA. By contrast, eliminating only non-irrelevant associated points need not remove other
projective tail points or the embedded irrelevant socle.

Finite-pattern exclusions specialize correctly to $\overline{\mathbb Q}$: preserve all equations and
invert every protected nonzero quantity in a finitely generated model, then reduce modulo a maximal
ideal. This transports nonexistence of a finite pattern, not associatedness, PH, depth, or a
valuation. Each bounded face still requires its own proof.
