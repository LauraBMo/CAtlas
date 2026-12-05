---
id: ref/chellali-salinier-2012
title: "Chellali–Salinier 2012: CA for degrees 5p^e, and the nine bad primes"
kind: reference
status: snippet-only
tags: [closed-degrees, 5p-e, bad-primes, composed]
rel:
  - [uses, meth/frobenius-char-p]
refs: []
url: "https://hal.science/hal-00748843"
support: text
created: 2026-12-02
updated: 2026-12-02
---

# La conjecture de Casas-Alvero pour les degrés $5p^e$

M. Chellali, A. Salinier, *La conjecture de Casas Alvero pour les degrés $5p^e$*,
An. Univ. Dunărea de Jos Galaţi Fasc. II Mat. Fiz. Mec. Teor. **4(35)**, no. 1–2 (2012), 54–62.
Also on HAL as `hal-00748843`.

CA holds in degree $5p^e$ **for $p\notin\{2,3,7,11,131,193,599,3541,8009\}$**. This is the
literature source of the nine-prime list that earlier notes in this project quoted from a secondary
summary; it is now attributed properly.

Two consequences for this database:

* `strat/n35` can state why $35=5\cdot7$ is *not* covered: $7$ is on the bad list.
* `fam/n35-composed` (`g(x^5)`, `g(x^7)`) is the characteristic-zero shadow of this family; the bad
 primes are exactly where those composed degrees escape the theorem.

**Provenance.** Citation and statement from a citing source's reference list and abstract snippet
(2026-12-02). The paper itself was not read.
