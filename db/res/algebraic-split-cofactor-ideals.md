---
id: res/algebraic-split-cofactor-ideals
title: "Complete Hasse ideals are exactly (193,t-22) and (11,t-3)"
kind: result
status: proved
tags: [algebraic-fibres, hasse-ideal, integer-cofactors, sharp-modular-boundary]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, meth/associated-prime-avoidance]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# Integer identities rather than a modular lift

For the first split polynomial, the assigned rows are
$$22-t,\qquad 181-17t,\qquad 9t-5.$$
They generate exactly $(193,t-22)$ in $\mathbb Z[t]$, with
$$193=(9t-5)+9(22-t),\qquad t-22=-(22-t),$$
and both reverse expansions immediate. Any common root in any field therefore requires
characteristic $193$ and $t=22$.

For the second, the four nonzero original rows $H_6,H_5,\Phi,H_3$ satisfy
$$-550=H_6(-9t^2-48t+221)+27\Phi,\qquad 2937=H_6(9t-204)+9H_5.$$
Thus $11=3\cdot2937+16\cdot(-550)$ belongs to the row ideal, explicitly
$$11=(-144t^2-741t+2924)H_6+27H_5+432\Phi.$$
Also $t-3=-4H_6-11(t+1)$, while the displayed expansions about $u=t-3$ put every row in
$(11,t-3)$. Hence the complete ideal is exactly $(11,t-3)$, not merely a subset or a local screen.


The constants are sharp: actual associated components at $(193,22)$ and $(11,3)$ satisfy all
original rows and exact-multiplicity gaps. No further cofactor from those same original systems
can exclude them. The proofs evaluate integer ideal identities in any associated residue field,
including embedded and nonreduced primes; they do not infer char-0 from modular nonexistence. The
multi-cell local model and arbitrary algebraic split families remain open.
