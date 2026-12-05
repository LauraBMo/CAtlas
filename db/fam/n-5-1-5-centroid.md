---
id: fam/n-5-1-5-centroid
title: "All n: (n−5,1^5) with the high-multiplicity root at the centroid"
kind: family
status: excluded
tags: [all-n, pattern, centroid]
characteristic: 0
rel:
  - [settled_by, res/n5-1-5-centroid]
  - [distinct_from, fam/n-5-1-5-simple-centroid, "same pattern, opposite centroid hypothesis: here the repeated root is the centroid, there a simple root is. The first is proved, the second is open — swapping them is the single most common error in this part of the project."]
  - [part_of, q/casas-alvero]
refs: []
support: code
evidence:
  - path: checks/n5-1-5-centroid/verify_case2.py
    cmd: "cd checks/n5-1-5-centroid && ./run.sh"
    status: pass
created: 2026-12-02
updated: 2026-12-02
---

# $(n-5,1^5)$, centroid case

Excluded for all $n$, with exact verifier 8/8. Not the whole pattern.
