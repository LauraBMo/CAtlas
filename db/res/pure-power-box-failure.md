---
id: res/pure-power-box-failure
title: "Coarsening normal forms show pure-power boxes are not universal"
kind: result
status: obstruction
tags: [obstruction, normal-form, box-basis, failure]
rel:
  - [part_of, q/universal-ia]
refs: []
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Boxes do not travel

Universal coarsening normal forms prove that the **pure-power box construction fails as a universal
pattern**. Concretely: on the word $(1,2,3,1,0)$ the section resultants prove PH, yet the shear systems
are inconsistent — ranks $3$ versus $4$ for $(A\mid b)$ at each coordinate — and the residual leading
monomial is $240zy^2$ at $z>y>x$.

So a staircase-style box basis (which works beautifully for the four-label staircase,
`res/staircase-minor`) cannot be the general mechanism. This card exists to stop the "just do the
staircase again in more variables" plan before it is implemented.

Report's own scope line: kills a universal pure-power box construction; not a counterexample to IA.
