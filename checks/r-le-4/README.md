# r-le-4 — multiplicity ≥ n−4 forces a pure power

Theorem: a monic `f ∈ C[x]` of degree `n` satisfying the Casas–Alvero hypothesis and having a root
of multiplicity at least `n−4` is `(x−a)^n`. Equivalently, a counterexample needs `n − m_max ≥ 5`.

`verify.py` checks the elimination identities, the positivity certificates in `certificates.txt`, and
the `n = 4…40` instantiations, in exact integer/rational arithmetic. No floating point decides
anything.

```bash
cd checks/r-le-4 && ./run.sh          # ~13 s, prints "RESULT: 69 / 69 checks passed"
```

Requires Python 3 and `sympy`. Recorded output: `verification-output.txt`. The full write-up is
`proof.md`; the Lean formalisation of the core is not vendored here.
