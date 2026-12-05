---
id: fam/high-multiplicity-root
title: "All n: a root of multiplicity at least n−4"
kind: family
status: excluded
tags: [all-n, multiplicity, complete]
characteristic: 0
rel:
  - [settled_by, res/r-le-4]
  - [distinct_from, fam/n35-mult-31, "n−4 bound leaves multiplicity 31 in degree 35 outside its reach (n−4=31 means multiplicity exactly 31 is inside; but 30 is not) — this card is the uniform theorem, that one is the single leftover boundary case in degree 35"]
  - [part_of, q/casas-alvero]
refs: [ref/castryck-2012, ref/ghosh-2024-dimension]
support: code
evidence:
  - path: checks/r-le-4/verify.py
    cmd: "cd checks/r-le-4 && ./run.sh"
    status: pass
created: 2026-12-02
updated: 2026-12-02
---

# $n-m_{\max}\le4$, all degrees

The complete all-$n$ theorem: a counterexample needs $n-m_{\max}\ge5$. Everything the project has
done since works inside that region.

A sharper but finite version was also recorded: $(d-4,1,1,1,1)$ excluded for $12\le d\le100$ by a
different route, which is now subsumed.
