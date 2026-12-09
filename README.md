# Casas–Alvero family database

[![Docs](https://img.shields.io/badge/docs-dev-blue.svg)](https://LauraBMo.github.io/CAtlas/dev/)
[![Browse](https://img.shields.io/badge/browse-families.html-1f6feb)](https://LauraBMo.github.io/CAtlas/dev/families.html)

A database of the **families of polynomials examined in the Casas–Alvero problem**, one card per
family, with the results that settle them, the methods that failed, the literature, and the open
fronts — plus the proof code that backs the claims.

It is a research instrument, not a paper: **nothing here proves or disproves the conjecture.** What
it does is make the state of the search *checkable*: every card that says a family is excluded must
point at a result card, and that result must point at evidence and a command.

```
278 cards · 87 families · 152 results · 9 methods · 17 references · 7 strata · 5 questions · 1 plan
56 web sources linked · 5 claims with runnable checks · every card readable in a browser
```

## Read it in five minutes

1. **Browse the cards as a graph** — [families.html](https://LauraBMo.github.io/CAtlas/dev/families.html).
   Search `n35`, click a family, follow `settled_by` to the theorem that closes it, or
   `distinct_from` to the theorem it must not be confused with.
2. **See the shape** — [containment tree](https://LauraBMo.github.io/CAtlas/dev/img/containment-tree.png):
   every family under its degree stratum, coloured by status.
3. **Ask what is left** — `bin/catlas open` (or `build/where-to-look.md`): open fronts, ranked by degree.

## Three ways to read it

**As a website.** The links above. The site is rebuilt from the cards on every push; nothing is
hand-written there.

**As an Obsidian vault.** Clone, then *Open folder as vault* → `db/`. Front matter is native,
`[[fam/some-card]]` links are native, so graph view, backlinks and search work with no plugin.
Split panes: one for `plan/attack-plan`, one for the family you are reading.

**As data.** `build/index.json` holds every card (id, title, kind, status, summary, edges, evidence,
headings); `build/graph.json` the graph; `build/graph.dot` / `graph.mmd` for Graphviz and Mermaid.
From Julia:

```julia
using CAtlas
d = load_db(".")                     # 278 cards
d.byid["fam/n35-centred-5-term"].status      # :excluded
[node.id for node in d.cards if node.status == "open"]
```

Or from the shell, `bin/catlas query "Lucas" --kind result`, `bin/catlas show fam/n35-six-terms`,
`bin/catlas path fam/n35-six-terms q/universal-ia`.

## What a card is

```markdown
---
id: fam/n35-centred-5-term            # must equal the path db/fam/n35-centred-5-term.md
title: "Degree 35, centred, exactly five nonzero terms (40,920 supports)"
kind: family                          # stratum family result method reference question plan
status: excluded                      # vocabulary per kind, checked
tags: [n35, support, sparse, centred, p-adic]
rel:
  - [part_of, strat/n35]
  - [settled_by, res/ca35-five-term]
  - [distinct_from, fam/n35-5-term-2-witness, "support statement vs witness-count statement"]
links:                                # the sources, one click away
  - title: "Descent-set obstruction"
    url: "https://arxiv.org/abs/2608.14726"
support: none                         # code | text | none — what backs the claim
---
```

Nine typed relations, each with a declared domain and range: `part_of`, `reduces_to`, `settled_by`,
`attacks`, `blocked_by`, `uses`, `supersedes`, `equivalent_to`, `distinct_from`. Reference in
[SCHEMA.md](SCHEMA.md).

**Status means what was checked, not what would be nice:**

| kind | statuses | |
|---|---|---|
| family | `excluded` `partial` `open` `near-miss` `counterexample` `survey` | excluded = no non-pure-power member |
| result | `proved` `formalized` `obstruction` `modular` `audit` `conditional` `retracted` | `modular` ≠ `proved`; `obstruction` ≠ counterexample |
| method | `active` `limited` `failed` `untested` | failed methods stay, with the reason |
| reference | `read` `partial` `snippet-only` `unread` | provenance, honestly |
| question | `open` `partial` `answered` | |
| stratum | `open` `partial` `closed` | |
| plan | `draft` `active` `superseded` | |

## How it stays true

`bin/catlas check` runs 26 rules with stable codes. The ones that matter:

- a card claiming `excluded`/`proved` needs `evidence:` **and** a `settled_by` edge to a result card;
- every `rel` and `refs` target must resolve, and every `url`/`links` entry must be `http(s)`;
- `part_of` must be acyclic, and the graph must stay in one piece;
- `distinct_from` **requires a note** — the look-alike pairs are the expensive mistakes.

**Provenance is declared, not implied.** Every card carries `support:` — `code` when a runnable check
lives in `checks/`, `text` when the argument is in the card itself, `none` when there is nothing here
to check. The browser shows it as a badge, so "no bundled check" is visible rather than assumed. Links
to the literature are `url:` (references) and `links:` (any card), and every card links to its own
source file on GitHub; every `checks/` path links to the code.

## The browser

`build/html/index.html` (also published at `/dev/families.html`) is one file with two tabs:

- **Card** — the selected card, its typed edges, its external links, its code, and a badge for
  `support`.
- **Graph** — the whole database, drawn with Cytoscape.js (inlined, so the page still works offline).
  Layered by default (stratum → family → result → method/reference), force layout on request,
  filters by kind and status. Click a node to read its card in a side panel without leaving the
  graph; click it again or double-click to highlight its neighbours. Drag a node to move it, drag
  the background to pan, wheel to zoom at the cursor. Right-click a node to open the full card, hide
  it, highlight only its `settled_by` or `part_of` neighbours, or centre on it; "reset view" brings
  hidden nodes back.

## checks/ — the code behind the claims

```
checks/r-le-4/              # multiplicity ≥ n−4 ⇒ pure power, all n     (~13 s, 69/69)
checks/n5-1-5-centroid/     # (n−5,1⁵) with the repeated root at the centre (~9 min, 8/8)
```

Each check is a directory with a `run.sh` and a README saying what it proves and what it costs. Cards
point at them from `evidence:`. Most of the project's computation lives *outside* this repository (in
the literature) and is not cited from here; adding a check is the single most useful contribution.

## Participate

- **Add a family card** — copy an existing one, keep the id equal to the path, run `bin/catlas check`.
- **Add a check** — a directory under `checks/`, a `run.sh`, a card that cites it with `cmd:` and
  `status:`.
- **Fix a status** — the most valuable edit. If a card claims more than its evidence says, downgrade
  it; if a claim is now proved, add the result card and the `settled_by` edge.

Full workflow, review checklist and the traps: [CONTRIBUTING.md](CONTRIBUTING.md).

## Gotchas

- **`catlas check` is clean on a clone** (0 errors, 0 warnings). It used to warn about evidence that
  lived outside the repository; that material is no longer referenced.
- **Maths needs the network.** The browser renders TeX with KaTeX from a CDN. Offline it falls back
  to the raw TeX — everything else in the page works with no network at all.
- **`modular` is not `proved`, an `obstruction` is not a counterexample, a `near-miss` is not a
  counterexample.** The status vocabularies are separate on purpose.
- **Look-alike cards.** "five monomials" vs "five distinct roots"; `(n−5,1⁵)` centroid vs
  simple-centroid; the CA35 40,920-support map vs the 2,976 2+1+1 certificates. `distinct_from`
  edges carry the note explaining the difference — read it before quoting a theorem.
- **Generated files.** `build/`, `docs/img/`, `docs/src/img/`, `docs/src/families.html` are outputs
  of `bin/catlas build`, including `docs/src/families.html` and `docs/src/img/`. Don't hand-edit them.
- **Obsidian vault root must be `db/`**, not the repository, or `[[fam/x]]` links will not resolve.
- **The site lives at `/dev/`** until a release is tagged; the root URL redirects there.
- **Julia ≥ 1.11** for the package (it uses no `[sources]` any more, but the tooling targets 1.11+).

## Layout

```
db/            the cards — the product
  strat/ fam/ res/ meth/ ref/ q/ plan/
checks/        proof code, one directory per claim
src/           the engine: parser, validator, graph, exporters, figures
bin/catlas      the CLI
docs/          Documenter site + generated browser and figures
test/          Pkg.test(): parser, database invariants, exporters
build/         generated: index.json, graph, browser  (gitignored)
```

## State of the mathematics

The cards record the all-`n` theorems (`res/r-le-4`, `res/three-roots`, `res/two-root-rigidity`,
`res/frobenius-descent`), the completed degree-20 six-root and degree-24 partial exclusions, the
complete degree-35 five-term map, the PH/IA reduction with its accepted scopes, and the bibliography
with provenance. The nearest literature neighbours are recorded, including two items that overlap
this work and are marked as leads, not evidence.

Open fronts: `build/where-to-look.md`. Plan: `db/plan/attack-plan.md`.

## Licence and citation

MIT for the code, CC BY 4.0 for the cards. See [LICENSE](LICENSE) and [CITATION.bib](CITATION.bib).
