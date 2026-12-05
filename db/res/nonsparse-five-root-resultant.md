---
id: res/nonsparse-five-root-resultant
title: "Explicit elementary resultants exclude the nonsparse five-root allocation"
kind: result
status: proved
tags: [five-distinct-roots, elementary-elimination, exact-resultant, nonsparse]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, meth/associated-prime-avoidance]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# Three necessary elementary equations

The highest distance equation at $d$ eliminates $e=(\nu+4)d-\nu-f$ without inverting a centre
distance or factorial. The next original coefficients become $P_3=3e_3$, $P_4=8e_4$, and
$P_5=60e_5$. Exact elimination in $f$ gives
$$\operatorname{Res}_f(P_3,P_4)=R^2,\qquad
\operatorname{Res}_f(P_3,P_5)=16\nu^2(d-1)^2S^2,$$
and $\Delta=\operatorname{Res}_d(R,S)$ is
$$2^5 3^8(\nu-2)^2(\nu-1)^2\nu^2(\nu+3)^2(\nu+4)^3(\nu+1)^5(\nu+2)^7
(37\nu^2+47\nu+108),$$
strictly positive for $\nu\ge3$. Thus no characteristic-zero open configuration exists.

The forward Sylvester implications preserve declared degrees. Positive-characteristic conclusions
would separately require $\Delta$ to remain nonzero. Independent F/U constructors, direct raw-row
checks, and three fraction-free Bareiss resultants validate the scalar certificate; an auxiliary
integral Gröbner constant is only a control.
