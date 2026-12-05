---
id: res/partial-repetition-12-cofactor
title: "The original later Hasse row eliminates the open residual-(1,2) family"
kind: result
status: proved
tags: [component-incidence, residual-degree-3, resultants, exact-cofactor]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, meth/associated-prime-avoidance]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# A fourth original row closes the family

Scale $d=1$ and eliminate $v$ using the top distance row. The zero and terminal rows give cleared
quadratics $A,B$, while the additional original $H_{\nu+4}G(t)$ row gives $C$. Exact Sylvester
eliminations satisfy
$$\operatorname{Res}_u(A,B)=2t^2E_\nu(t),\qquad \operatorname{Res}_u(A,C)=4P_\nu(t),$$
with both $E_\nu,P_\nu$ of declared degree six. Hence badness forces their double resultant
$$D(\nu)=-32(\nu+3)(\nu+5)^4\Phi(\nu)\Psi(\nu)$$
to vanish. Complete residue tables modulo $11$ have no zero entry for either factor, proving
$D(\nu)\ne0$ for every integer $\nu\ge3$. The Sylvester–Bézout identities are formed before
specialization, so degree drops do not create an escape.

At $\nu=3$, $E_3$ is the previously found irreducible sextic local survivor and the new row is
$H_7G(t)$. Thus that local family is eliminated on its full open locus; it was never an associated
counterexample. The proof uses only original rows and applies in every characteristic-zero
associated residue field, without PH, residual splitting, reality, or reducedness assumptions. An
independent constructor reproduced all raw forms, all claimed original Hasse rows, and the exact
resultants.
