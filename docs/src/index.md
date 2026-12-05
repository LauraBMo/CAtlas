```@meta
CurrentModule = CAtlas
```

# Casas–Alvero family database

A card database of the families of polynomials examined in the Casas–Alvero problem: one markdown
file per family, with the results that settle it, the methods that failed, the literature and the
open fronts — plus the code that backs the claims. Nothing here proves or disproves the conjecture;
what it does is make the state of the search checkable.

**213 cards** · 59 families · 115 results · 9 methods · 17 references · 7 strata · 5 questions ·
1 plan · 206 run reports, each cited by a card or listed in the superseded ledger.

## Browse

**[Open the interactive browser →](families.html)** — search by id, title or status, click through
`part_of` / `settled_by` / `distinct_from` edges, and see each card's local neighbourhood. One
self-contained HTML file: no server, no network, no tracking.

![Containment tree](img/containment-tree.png)

*Every family placed under its stratum, coloured by status: green excluded, amber partial, red open,
grey closed.*

![Kind × status](img/card-matrix.png)

*The empty cells are meaningful: no family is `proved` (families are `excluded`), no result is
`open` (openness lives in questions and families).*

![Card anatomy](img/card-anatomy.png)

*One card and its typed neighbourhood — the figure that explains the schema better than prose does.*

## Read the cards as files

`db/` is an Obsidian vault: open it as the vault root and `[[fam/x]]` links, backlinks and graph view
work with no plugin. Every card's front matter is documented in `SCHEMA.md`, the workflow in
`CONTRIBUTING.md`, and the command line is:

```bash
bin/catlas check      # 26 rules; errors mean the database is inconsistent
bin/catlas open       # open fronts, ranked by degree
bin/catlas build      # regenerate build/, the figures and the browser
```

## The API

```@index
```

```@autodocs
Modules = [CAtlas]
```
