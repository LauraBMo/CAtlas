---
id: ref/giraudin-2026-recycled
title: "Giraudin 2026 (Hexagon): 'type' = recycled roots, AI-generated, no human check"
kind: reference
status: snippet-only
tags: [unrefereed, ai-generated, recycled-roots, type, degree-24]
rel:
  - [uses, meth/frobenius-char-p]
refs: []
url: "https://hexagonmath.org/2611.00040v1"
support: text
created: 2026-12-02
updated: 2026-12-02
---

# Recycled roots under reduction and descent

D. N. Giraudin, *Recycled roots under reduction and descent in the Casas-Alvero problem*,
Hexagon preprint `hexagon:2611.00040v1` (3 Nov 2026), CC BY 4.0.

**Provenance warning — read before using.** The record page itself labels the work
"Primarily AI-generated text" and "Human understanding: no parts", and lists an LLM among the tools.
It is not refereed, not checked by a human, and **must not be cited as a theorem**. It is recorded
here because its *statements* overlap this project's work closely enough that ignoring it would be
worse.

Content as claimed: the **type** of a CA polynomial is one less than the minimal number of its roots
needed to meet every Hasse derivative $H_1f,\dots,H_{d-1}f$ — i.e. exactly the project's
"recycled-root count" / witness count. Claims:

* type does not increase under reduction mod $p$, nor under descent $np^e\to n$ in characteristic $p$;
* for type $\le2$ the hypothesis is $p\nmid N_n$ for an explicit $N_n$, computed nonzero for
 $3\le n\le22$ and $n=24$ — hence **no degree-24 counterexample of type ≤2**;
* infinite degree families where every counterexample has type $\ge3$ ($5\cdot8009^e$, $6p^e$,
 $7p^e$–$10p^e$, $20p^e$, $24p^e$), and for type $\ge4$ the first such degrees.

How to use it: as a *lead*, not as evidence. The degree-24 type-≤2 claim is the kind of statement
this project could check independently with the machinery of `fam/n24-support-5-term` and
`res/n35-two-witness`; that check has not been done.
