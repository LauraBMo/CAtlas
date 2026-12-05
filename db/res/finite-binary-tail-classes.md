---
id: res/finite-binary-tail-classes
title: "Good-prime certificates for 173052 degree-13 words and 306 sparse degree-20 words"
kind: result
status: proved
tags: [finite-enumeration, good-primes, declared-resultant, binary-matrix]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, meth/macaulay-minor]
support: text
created: 2026-12-05
updated: 2026-12-05
---

# Complete declared matrices, not modular counterexamples

Each class is enumerated in full. For every word, the complete Sylvester matrix retains every
declared leading zero and infinity column. A recorded prime with nonzero determinant proves that the
integer resultant itself is nonzero. The degree-$13$ selected primes have histogram
$32216,25706,57506,31892,12264,13468$ at $2,3,5,7,11,13$; the degree-$20$ histogram is
$240,54,8,0,4,0$ at those primes.

Independent literal and cut-composition/complete-h constructors compare all $76,315,932$ integer
matrix entries at degree $13$ and all $374{,}850$ in the sparse degree-$20$ class. They verify
$2,076,624$ and $5,814$ original Hasse identities respectively, together with all earlier-prime
eliminations. Sanitizer runs and the preceding $81,712$-word regression also pass.

For a binary nonzero prefix $u$, associated primes come from its irreducible factors. Such a factor
also dividing the last form would make the resultant vanish. Thus the certificates prove direct
associated-prime avoidance over every characteristic-zero field, without PH, reducedness, openness,
or root splitting. The result is scoped A plus word-specific B, not a uniform determinant or general
degree-$20$ coverage.
