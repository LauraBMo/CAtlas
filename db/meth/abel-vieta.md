---
id: meth/abel-vieta
title: "Abel–Vieta moment calculus: root moments on a bad component"
kind: method
status: active
tags: [abel, newton, moments, associated-primes]
rel:
  - [uses, res/abel-newton-system]
  - [uses, res/divided-hasse]
refs: [ref/abel-goncharov]
links:
  - title: "Yakubovich, Abel–Goncharov"
    url: "https://arxiv.org/abs/1504.00274"
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Abel–Vieta moment calculus

On a bad component the roots of the Abel polynomial $G_a$ are
$\{0,0\}\cup\{y_1,\dots,y_s\}\cup\{\zeta_1,\dots,\zeta_{r-1}\}$, and
$G_a(y_i)=y_i^2\rho_i$ holds globally. Newton's identity then gives the complete integral system

$$P_k=\sum_{j=1}^{\min(k-1,L)}(-1)^{j+1}F_jP_{k-j}+\mathbf 1_{k\le L}(-1)^{k+1}kF_k\qquad(k\ge1),$$

with $P_k=\sum_i y_i^k+\sum_j\zeta_j^k$ and $P_0=n$. The $k=1,2$ equations are the two known
Abel–Vieta laws; $k\ge3$ is new and is *not* a formal consequence of the first two (the Jacobian
carries a nonzero Vandermonde times a factorial).

Real-rooted bad specialisations must satisfy a strict inequality; the nonreal branch has an exact
algebraic-squareness criterion. What is missing is the same thing as everywhere else: a
nonvanishing theorem. Self-roots are reformulated, not excluded.
