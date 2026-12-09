---
id: res/h6-reality-separation
title: "h6 reality: vertical-line obstruction and one-real/two-pair separation"
kind: result
status: proved
tags: [h6, vertical-line, reality, real-node-separation]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/h6-moment-obstruction]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# General transport, a vertical-line proof, and the remaining inequality

All-h omitted-slot transport gives $m_j=M$ for $j<h$ and $m_h=M+(-1)^h hE$. Forgetting one order
does not provide an induction hypothesis on the same scalar data. In real coefficients,
interlacing and endpoint products allow at most one real node when $h$ is even and none when $h$
is odd, with conjugate weights equal by Vandermonde uniqueness.

For $h=6$, write the possible nonreal correction as $t(t-1)\ell$ with $\deg\ell=2$. Simple
nonreal nodes force $\ell$ real, and common nonreal roots give $\ell=0$. Thus all such nodes lie on
$\operatorname{Re}\lambda=c=-\beta/(2\alpha)$. Writing $Y_2=\sum u_i y_i^2$, the first three
moments give
$$cS=M,\qquad Y_2=M(c-1),\qquad 3c-2c^2=1,$$
while $c>1$. Since $3c-2c^2-1=-(2c-1)(c-1)$, this is impossible for $c>1$. A real node in that
case forces $\ell=\alpha(t-r)^2$, giving the same axis. The quintic is therefore real and leaves one
real node $r>1$ with two conjugate pairs.

The h=6 arbitrary-integer-weight bound $E\le\binom M6$ is **not proved**. This is only reality and
node separation, not an h=6 A-route exclusion or an $h\ge7$ reality claim. Both primary and
independent vertical-elimination checks and the exact saturation family verify the scope.
