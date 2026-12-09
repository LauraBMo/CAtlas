---
id: res/h5-omitted-slot-bound
title: "Two conjugate pairs and a 72884-term positive shift close the h=5 omitted slot"
kind: result
status: proved
tags: [h5, quartic-conjugate-closure, two-pair-resolvent, positive-shift]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/h4-omitted-slot-bound]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# Exact shifted moments and the two-pair resolvent

Collision transport gives the odd-sign relation
$$e_5(D_d)=e_5(D_z)-q^5\binom N5,$$
so higher-row badness forces $m_5=M-5E$ where $E=\binom N5$. The sequential power sums are
$$p_1=q(M-m_1),\quad p_2=q^2(m_2-M),\quad p_3=q^3(M-m_3),
\quad p_4=q^4(m_4-M),\quad p_5=q^5(M-m_5),$$
with the even-index signs explicitly corrected; no unified even-$j$ formula is used.

The quartic conjugate-closure argument writes $f=g+ih$ with $h=t(t-1)\ell$ and $\deg\ell\le1$.
Real nodes force $\ell=\ell'=0$, while the derivative/factor identities otherwise put every
original nonreal node in one half-plane, contradicting the real first moment. Hence $f$ is real.
Four real nodes are ruled out by the negative moment determinant, and two real nodes contradict
the strict negative derivative scalar. Only two nonreal conjugate pairs remain, with equal weights
within each pair.

Their third/fourth moment equations eliminate to a sextic resolvent $\mathcal P_5(E)=0$; the
possible $A=B$ denominator is independently excluded. Exact substitution gives
$$120^6\mathcal P_5(\binom M5+T)=\sum c_{rijk}T^rB^iK^jL^k$$
with 72,884 strictly positive integer coefficients. If $E>\binom M5$, setting $T=E-\binom M5>0$
makes the sum strictly positive, already through its $T^6$ part. Therefore $E\le\binom M5$, while
the original omitted slot requires $E=\binom N5>\binom M5$. This is the desired contradiction.

The pentagonal specialization $\mathcal P_5(E;1,1,1)=2985984000000(E-1)^6$ realizes equality and
is only a complex local control. A full independent resultant/Singular replay checked it and every
sign coefficient, and both corrected lightweight transport guards passed with fresh hashes.
