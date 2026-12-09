---
id: res/n12-zero-later-row-resultant
title: "All 16834 coefficients are positive in the N=12 zero-later-row resultant"
kind: result
status: proved
tags: [n12, zero-later-row, arbitrary-parameters, positive-resultant]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/n11-zero-later-row-resultant]
  - [distinct_from, res/n12-simple-terminal-resultant, "The zero-later-row uses actual order a+b at zero rather than the full thirteenth equation Q13=0; the rising-factorial sign is plus, not the N=11 minus."]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Plus-sign zero-row identity and positive support

The original zero coefficient satisfies
$$H_{a+b}G(0)=-\frac{\widehat Z_{a,b}}{13!},\qquad
\widehat Z_{a,b}=Q_{13}+(a+b+1)_{13},$$
with **plus** before the rising factorial. More generally the sign is $(-1)^N$, explaining the
accepted $N=11$ minus sign. The terminal input is
$T_{12}=((a+b)u+b)\widehat R+u(u+1)\widehat D$, and both inputs have degree $13$ with nonzero
leading coefficients $13!(a+b+6)$ and $13!$.

Exact SymPy subresultants and an independent division-free Sage $26\times26$ determinant give
**16,834 strictly positive coefficients** for $\operatorname{Res}_u(T_{12},\widehat Z)$. Its
support is the full degree-$182$ triangle except $(0,0)$ and $(182,0)$; its primitive cofactor is
also coefficientwise positive. A third direct constructor verifies all 676 matrix entries, integer
content, fixed resultants and literal Hasse regressions with $b>12$. Consequently a bad exact-open
associated residue field would force a positive integer to vanish in characteristic zero, which is
impossible.

This proves only the stated zero-later-row face, not $Q_{13}=0$, collision/degree-drop faces or an
all-$N$ induction. Swapping the two odd-degree inputs changes the resultant sign, so the declared
order $\operatorname{Res}(T,\widehat Z)$ is retained.
