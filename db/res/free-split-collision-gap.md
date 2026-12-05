---
id: res/free-split-collision-gap
title: "A nonzero collision gap excludes every transcendental split-cluster fibre"
kind: result
status: proved
tags: [collision-degeneration, transcendence, hasse-gap, embedded-primes]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, meth/associated-prime-avoidance]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# Specialize the assigned polynomial, not the associated prime

For $\Phi(T)=H_KG_T(d)\in k[T]$, collision at $T=0$ gives
$$G_0=A(X)R(X)(X-d)^K,\qquad \Phi(0)=H_KG_0(d)=A(d)R(d)\ne0.$$
Thus $\Phi$ is a nonzero polynomial. Badness would require $\Phi(t)=0$ at the transcendental split
parameter $t$, which is impossible. Moving roots cannot meet fixed roots before collision, because
that would make a nonzero polynomial in $T$ identically zero; the declared multiplicities are exact.

The argument specializes only the original assigned Hasse polynomial inside the associated residue
field. It therefore needs no flatness, no reduction of the proper-prefix algebra, and no transport of
associated primes. Embedded and nonreduced structure is retained. On algebraic fibres the argument
leaves exactly the necessary target restriction $\Phi(t)=0$, which is not sufficient without every
other original equation and the associated-prime condition.

The binary and nonbinary boundaries are explicit: $9t-5$ with gap $-5$, and
$-t^3-6t^2+21t-4$ with gap $-4$. Their actual $\mathbb F_{193}$ and $\mathbb F_{11}$ bad associated
components lie on algebraic target fibres and are not characteristic-zero counterexamples. A
multi-cell nonsplit-residual calculation independently gives $68t^3-102t-12$ with gap $-12$.
Literal and Hessenberg constructors, whole-line Hasse checks, primary decompositions, and definite
good-prime minors validate these controls.
