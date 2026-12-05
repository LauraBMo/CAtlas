---
id: res/n5-1-5-centroid
title: "$(n-5,1^5)$ with the high-multiplicity root at the centroid: excluded"
kind: result
status: proved
tags: [pattern, centroid, all-n]
rel: []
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

When the root of multiplicity $n-5$ is the centroid, the pattern is impossible. Exact verifier:
8/8 checks, 8 min 23 s.

**Do not conflate with the simple-centroid case** ([[fam/n-5-1-5-simple-centroid]]), which is open,
nor with the $(n-5,1^5)$ pattern as a whole. The nine-combination eliminant's integer-root set is
$\{-1,2,3,4,5\}$.
