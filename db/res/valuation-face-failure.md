---
id: res/valuation-face-failure
title: "Parent valuations are not conserved by Frobenius lower faces"
kind: result
status: obstruction
tags: [obstruction, valuations, frobenius, faces]
rel:
  - [part_of, q/universal-ia]
  - [uses, res/frobenius-root-gap]
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Valuation faces are not functorial

The natural induction "prove the statement on a Frobenius lower face, then lift the valuation" fails:
**parent valuations are not conserved** when passing to the lower face. The report gives the exact
scoped obstruction.

This is the small lemma that kills a large plan. The Frobenius root-gap theorem
(`res/frobenius-root-gap`) gives a *necessary* bound; the tempting next step is induction on the face
where the bound is attained, and this card says that step does not preserve the data it needs.
