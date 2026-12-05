# n5-1-5-centroid — (n−5,1⁵) with the repeated root at the centroid

Theorem: no monic `f ∈ C[x]` with the Casas–Alvero property has the multiplicity pattern
`(n−5,1,1,1,1,1)` when the `(n−5)`-fold root is the centroid.

**This is not the whole pattern.** The complementary case — a *simple* root at the centroid — is
open, and `db/fam/n-5-1-5-simple-centroid.md` records that. Do not merge the two cards.

```bash
cd checks/n5-1-5-centroid && ./run.sh    # ~8–10 minutes, exact arithmetic
```

Requires Python 3 and `sympy`. `verification-output.txt` is the recorded run (8/8 checks, 8 min 23 s)
from the project; it is **not** re-run by CI because of the runtime.
