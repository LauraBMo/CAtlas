---
id: fam/n35-six-terms
title: "Degree 35, six or more terms — the open frontier"
kind: family
status: open
tags: [n35, open-frontier, dense]
degree: 35
characteristic: 0
note: "No exclusion method in the project reaches six terms at degree 35; sparse stratification is exhausted."
rel:
  - [part_of, strat/n35]
refs: [ref/marashdeh-2026]
links:
  - title: "Descent-set obstruction"
    url: "https://arxiv.org/abs/2608.14726"
support: text
created: 2026-12-02
updated: 2026-12-02
evidence: []
---

# Six terms at degree 35

The honest frontier. Marashdeh's count says a counterexample needs at least four terms in centred
form; the project excludes up to five. Six is where both stop.

Why it is hard: six terms means $\binom{33}{5}=237\,336$ supports — 5.8 times the five-term map —
and the zero-binomial split becomes much weaker (fewer supports have all binomials vanishing at one
prime), so the cheap filter that closed 40,424 of 40,920 rows does not scale.

What would change the situation: a uniform criterion in the support that does not enumerate it
(e.g. a nonvanishing theorem for the resultant of a support-parametrised residual system), which is
the same shape of statement as [[q/universal-ia]]. See [[plan/attack-plan]].
