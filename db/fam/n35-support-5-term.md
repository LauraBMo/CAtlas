---
id: fam/n35-support-5-term
title: "Degree 35, at most five nonzero terms (ordinary basis)"
kind: family
status: excluded
tags: [n35, support, sparse, headline]
degree: 35
characteristic: 0
rel:
  - [part_of, strat/n35]
  - [reduces_to, fam/n35-centred-5-term]
  - [settled_by, res/ca35-five-term]
refs: [ref/marashdeh-2026, ref/schaub-spivakovsky-2024-badprimes]
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Degree 35, ≤5 terms — the headline sparsity result

Every monic degree-35 polynomial over a characteristic-zero field with **at most five nonzero
terms** in the ordinary monomial basis fails CA.

Why it follows from the centred cards: CA is invariant under $x\mapsto x+c$, translation preserves
degree and monicity, and reduces the number of terms to at most five with $a_{34}=0$. Then it is
either [[fam/n35-centred-5-term]] (five terms) or [[fam/n35-centred-4-term]] (fewer).

This is the widest completely settled sparse class in the project, and the reason six terms is the
honest frontier at degree 35.
