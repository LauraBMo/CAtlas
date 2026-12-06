# ca35-odd-three-pair — full-support odd three-pair forms in degree 35

Backs [`res/ca35-odd-three-pair-full-support`](../../db/res/ca35-odd-three-pair-full-support.md).

For $m\in\{5,\dots,8\}$, $p+q+s=m$, $r=35-2m$, $g(y)=(y-U)^p(y-V)^q(y-W)^s$ and
$f(x)=x^r g(x^2)$ with every $c_0,\dots,c_{m-1}$ nonzero: $x=0$ is a shared root for every
derivative except the *rungs* $k=r,r+2,\dots,33$; on a rung $H_kf(x)=h_k(x^2)$, so the witness is
one of the pairs. After $U=1$ the top rung is linear in $W$ (coefficient $-s$ or $595-s$); solving it
leaves univariate polynomials in $V$ over $\mathbb Q$, one per remaining rung. `verify.jl` checks
that every labelled rung-to-pair assignment has a unit gcd, in exact arithmetic (Nemo/FLINT), via
`CasasAlvero.three_pair_ledger`.

What it asserts (the card's numbers, then one step beyond them):

| check | expected |
|---|---|
| multiplicity partitions | 14 |
| labelled systems | 44,226, every one with a unit $\mathbb Q$-gcd |
| identically zero branches | 0 |
| Hasse identities $h_k(x^2)=H_kf$ | 96 |
| top-rung $W$-coefficients | $-s,-s,595-s$ |
| all 52 ordered compositions (every choice of the pair scaled to 1) | 179,334 systems, all unit gcd |

```bash
cd checks/ca35-odd-three-pair && ./run.sh     # prints "RESULT: 10 / 10 checks passed"
```

Requires Julia ≥ 1.11; `run.sh` instantiates `Project.toml` (Nemo and
[CasasAlvero.jl](https://github.com/LauraBMo/Casas-Alvero.jl) at a pinned commit).
Runtime: ~26 s after the first instantiate and precompile. Recorded output: `verification-output.txt`.

This is an independent re-implementation: it shares no code with the SymPy and Sage ledgers the
card mentions, and it does not reproduce their case-stream digests (their format is not in this
repository). The `uses` column is this implementation's own gcd-use histogram.
