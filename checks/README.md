# checks/ — the code behind the claims

One directory per check. A check is the *executable* form of a card's claim, and every card that
says `excluded` or `proved` points here (or explains why it cannot).

```
checks/<name>/
├── README.md     what it proves, what it needs, how long it takes
├── run.sh        one command, exits non-zero on failure
└── …             the script and its data
```

Cards reference a check from their `evidence:` block:

```yaml
evidence:
  - path: checks/r-le-4/verify.py
    cmd: "cd checks/r-le-4 && ./run.sh"
    status: pass            # pass | fail | skip | na | unknown
```

`bin/catlas check` verifies that the path exists; it never runs the command (a card database must
not execute arbitrary code on `check`). Run checks explicitly.

**Scope note.** Most of the project's computations live outside this repository, in the run
directories (`.ultramath/<swarm>/mN/`), and are cited with `external: true`. What is vendored here
is the subset that is small, self-contained and worth having next to the cards: the checks
below. Expanding this directory is the most useful contribution the repository can receive.

| check | proves | runtime |
|---|---|---|
| [`r-le-4`](r-le-4/) | a CA polynomial with a root of multiplicity ≥ n−4 is a pure power (all n) | ~13 s |
| [`n5-1-5-centroid`](n5-1-5-centroid/) | the (n−5,1⁵) pattern is impossible when the repeated root is the centroid | ~8–10 min |
| [`ca35-odd-three-pair`](ca35-odd-three-pair/) | degree 35: full-support odd three-pair forms are not CA (44,226 + 179,334 exact gcds; Julia) | ~26 s |
