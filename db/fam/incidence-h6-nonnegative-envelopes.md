---
id: fam/incidence-h6-nonnegative-envelopes
title: "h=6 omitted slot: nonnegative two-ended derivative-envelope regions"
kind: family
status: excluded
tags: [h6, taylor-envelope, derivative-location, compensated-pairs]
characteristic: 0
rel:
  - [part_of, fam/incidence-h6-open-moment-target]
  - [settled_by, res/h6-two-ended-derivative-location]
  - [distinct_from, fam/incidence-h6-simple-pair-multiplicities, "The envelopes permit arbitrary pair multiplicities and compensated unstable pairs, without Rolle sharpness or even weights."]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Arbitrary weights under explicit Taylor-envelope gates

For the real one-real/two-pair reduction, the right gate requires nonnegative coefficients of
$$R(u)=(u+r)^k(u^2+Au+P)^m(u^2+Bu+Q)^n.$$
The reflected left gate requires nonnegative coefficients of the polynomial with pair factors
$q(r+z)$, with real-node offset $s=r-1$. Exact stable and compensated conditions permit negative
traces, using one linear factor per unstable pair copy.

The right gate proves $E\le\binom M6$; the left gate proves it together with $r\le2$. Together they
keep every real root of every intermediate derivative in $[-s,1]$. Original higher-row models in
these exact regions cannot satisfy $\binom N6>\binom M6$. Outside the gates, asymmetric positivity
and the Hasse gap remain open.
