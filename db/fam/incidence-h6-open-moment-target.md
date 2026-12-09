---
id: fam/incidence-h6-open-moment-target
title: "The h=6 omitted slot: real one-node/two-pair geometry, bound open"
kind: family
status: partial
tags: [component-incidence, h6, omitted-slot, open-inequality]
characteristic: 0
rel:
  - [part_of, fam/word-universe]
  - [blocked_by, res/h6-moment-obstruction]
  - [distinct_from, fam/incidence-h5-omitted-slot, "h=6 has even-signed transport and a quintic with a quadratic imaginary branch; h=5 does not supply its reality or bound."]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# The still-open $h=6$ omitted-slot face

For exact multiplicity $a\ge1$ at $z$, require six distinct residual distances and orders
$N-1,\ldots,N-5$ at $z$, with $N-6$ assigned to another centre $d$. Arbitrary positive distance
multiplicities and nonreal residuals are allowed. The transport gives
$$m_1=\cdots=m_5=M,\qquad m_6=M+6E,\qquad E=\binom N6,$$
and has endpoint signs and node laws of the opposite parity from $h=5$.

Real-coefficient analysis first excludes five-real and three-real configurations. The subsequently
proved vertical-line obstruction establishes reality in the remaining quadratic branch, leaving only
one real node $r>1$ with two nonreal conjugate pairs. See [[res/h6-reality-separation]] for that
proof, which does not extend automatically to $h\ge7$.

The general remaining problem is the arbitrary positive-integer coefficient inequality
$E\le\binom M6$ for the real-node/two-pair power-sum equations. It is now proved on the named
subfamilies [[fam/incidence-h6-simple-pair-multiplicities]] ($m=n=1$, arbitrary $b,k$),
[[fam/incidence-h6-even-repeated-pairs]] (common even weights $B,m$), and
[[fam/incidence-h6-two-cubic]] (independent two-cubic orbit weights), supplemented by
[[fam/incidence-h6-first-repeated-pair-m8]] and the explicit gated region
[[fam/incidence-h6-nonnegative-envelopes]], the inverse-gated finite range
[[fam/incidence-h6-inverse-small-weights]], the modulus-gated family
[[fam/incidence-h6-unit-excess]], and the complete $M=9$ tuples in
[[fam/incidence-h6-asymmetric-m9]]. These are genuine exclusions on their original higher-row
subfaces, not merely numerical examples. The inverse-resolvent and local collision-bound
countermodel are recorded separately in [[res/h6-inverse-resolvent-collision-no-go]].

Exact sixth-root data realize equality at $E=1=\binom66$, so any further comparison must be
non-strict. **Arbitrary asymmetric weights outside those forms, and the separate Hasse-gap branch,
remain open. The general bound is not yet a theorem, and no full $h=6$ exclusion is claimed.**
