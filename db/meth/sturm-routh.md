---
id: meth/sturm-routh
title: "Sturm / Routh–Hurwitz — real-rooted strata only"
kind: method
status: limited
tags: [sturm, hurwitz, real-roots, failed-generalisation]
rel:
  - [attacks, fam/real-rooted]
refs: [ref/casas-alvero-2001]
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Sturm, Routh–Hurwitz, and what they cannot do

Hurwitz/Routh and Liénard–Chipart are *stability* criteria; Sturm counts only **real** roots.
Anything built on them stays inside the real-rooted (collinear) subclass
([[fam/real-rooted]]), which is where they were used successfully — order capacity and a cover
theorem.

The tempting generalisation is a sign-change/root-count equality across a one-parameter family.
It fails as soon as multiplicities appear: for $f=(x+1)^2$, $b=0$, $Q=(1-t)^2$ there is one sign
change but $P=2$. Only the Descartes rule survives that test.

**Consequence for the plan.** CA is not a Routh–Hurwitz stability condition. A "Sturm for CA"
must first solve the multiplicity bookkeeping that these classical tools ignore; that is why the
route is parked rather than pursued.
