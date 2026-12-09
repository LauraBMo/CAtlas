---
id: res/primary-suitable-specialization
title: "Primary-suitable specialization: horizontal primes, flat NZD transport, and countermodels"
kind: result
status: proved
tags: [associated-primes, flat-specialization, component-survival, quotient-flatness]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/component-depth-decomposition]
links:
  - title: "Stacks: flat base change and associated primes"
    url: "https://stacks.math.columbia.edu/tag/0312"
  - title: "Stacks: horizontal associated primes"
    url: "https://stacks.math.columbia.edu/tag/05C1"
  - title: "Stacks: localization of associated primes"
    url: "https://stacks.math.columbia.edu/tag/0310"
  - title: "Stacks: local flatness criterion"
    url: "https://stacks.math.columbia.edu/tag/00MF"
support: text
created: 2026-12-05
updated: 2026-12-05
---

# Conditional componentwise transport, not a new word exclusion

For a Noetherian domain $R$ and a finite-type $R$-flat algebra $A$, every associated prime is
horizontal: it is the contraction of an associated prime of $A_K$, $K=\operatorname{Frac}(R)$.
Contractions of a generic primary decomposition of zero give a primary decomposition of zero in
$A$, including embedded primes. Flat base change does not by itself make each component primary.

For a flat local map of Noetherian local rings,
$$\bar g\text{ is a NZD on }A/\mathfrak mA
\quad\Longleftrightarrow\quad
g\text{ is a NZD on }A\text{ and }A/gA\text{ is }R\text{-flat}.$$
Tensoring proves the forward implication, and the local flatness criterion proves the reverse.


If every generic associated prime containing $g$ has a point over a common base point, and $g$ is
a NZD on the corresponding local special fibres, then no such bad horizontal component exists.
For a finite-type $\mathbb Q$-algebra, nonemptiness gives a common closed point with number-field
residue field; avoidance after faithfully flat extension to $\overline{\mathbb Q}$ descends. This
never says that generic associated primes remain associated in the special fibre.

Three exact countermodels delimit the hypotheses: component survival without flatness fails in
$R[u,v]/(tu)$; a bad component disappears in $R_t\times R$; and the flat generic domain
$R[u,v]/(uv-t)$ acquires new bad special associated primes. The remaining obligation is genuine
special-fibre NZD, not a root-pattern hit or primitive value.
