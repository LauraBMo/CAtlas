---
id: res/universal-ia-gate
title: "Universal IA: the gate, and the eight accepted scopes around it"
kind: result
status: obstruction
tags: [ia, ph, gate, associated-primes, closure-criteria]
rel:
  - [part_of, q/universal-ia]
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Universal IA: what the gate is

With $m=n-1$, $s=w-1$, $r=n-w=m-s$, $L=n-2$, the actual integral recurrences
$F_d=-\sum_{h<d}\binom{n-h}{d-h}(-b_d)^{d-h}F_h$, $U_d=F_d-\sum_{h\le s}e_h(y)U_{d-h}$, and
$P_a=(U_r,\dots,U_{L-1})$, $A_a=K[y]/P_a$, $g_a=U_L$:

$$\textbf{universal IA}:\quad \forall a\ \text{actual},\ g_a \text{ is a nonzerodivisor on } A_a
\iff g_a\notin\mathfrak p\ \ \forall\mathfrak p\in\operatorname{Ass}(A_a).$$

PH (regularity of the prefix) is a **separate gate**; a proof of IA may not assume it casually.
Four closure routes are on record: (A) associated-prime avoidance, (B) a genuine nonzero critical
Macaulay minor, (C) a terminal-chart unit $1\in(P_a,g_a,y_c-1)$ or $C_a\neq0$, (D) an exact
characteristic-zero counterexample.

The eight an audit reports each closed a scope: componentwise prime transport, a deep
$n=20$ bad fibre (rank loss at eleven primes, a 1,275-row minor of residue 39 at $p=43$), the
lattice invariance $M_{\rho_i}=T_iM_g$ with $T_i\in GL(q,\mathbb Z)$, the reversed chart identity,
the trace/Bézoutian rearrangement, primitive centre scaling, the pure-terminal criterion
$z^\delta\in I$, and Abel–Vieta root geometry. None of them is universal IA.
