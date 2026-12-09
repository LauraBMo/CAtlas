# Card schema

Everything a card may contain, and every rule `catlas check` enforces.

## File layout and ids

```
db/<prefix>/<slug>.md        id = <prefix>/<slug>
```

`<slug>` matches `^[a-z0-9][a-z0-9-]*$`. The prefix fixes the kind:

| prefix | kind | one card per |
|---|---|---|
| `strat` | stratum | degree or characteristic range |
| `fam` | family | family of polynomials / words |
| `res` | result | theorem, obstruction or computation with evidence |
| `meth` | method | approach, working or failed |
| `ref` | reference | paper, preprint, formalisation |
| `q` | question | open question |
| `plan` | plan | attack plan / priority list |

## Front matter

```yaml
---
id: fam/n35-centred-5-term        # required, must equal the path
title: "…"                        # required
kind: family                      # required
status: excluded                  # required, vocabulary per kind below
tags: [n35, support, sparse]      # optional, lowercase-dash
rel:                              # optional, typed edges
  - [part_of, strat/n35]
  - [distinct_from, fam/x, "why the two must not be merged"]
evidence:                         # only for `support: code`
  - path: checks/r-le-4/verify.py # in-repo, under checks/
    cmd: "cd checks/r-le-4 && ./run.sh"   # how to verify
    status: pass                  # pass | fail | skip | na | unknown
    sha256: "…"                   # optional pin
refs: [ref/marashdeh-2026]        # optional, must point at kind: reference
support: text                     # required: code (a check in checks/) | text (argument in the card) | none
url: "https://arxiv.org/abs/…"    # reference cards: the canonical link
links:                            # any card: further web sources
  - title: "Descent-set obstruction"
    url: "https://arxiv.org/abs/2608.14726"
created: 2026-12-02
updated: 2026-12-02
note: "one line saying what is left"   # optional, shown by `catlas open`
degree: 35                        # optional, used for ordering open fronts
characteristic: 0                 # optional
x-anything: …                     # extension keys must start with x-
---
```

Value syntax is a YAML subset: block mappings and sequences, inline `[a, b]`, quoted strings,
integers, booleans, `null`. **Rejected on purpose**: tabs, `{…}` flow mappings, anchors, multi-line
scalars, duplicate keys. If the parser cannot read it, it says which line.

## Status vocabularies

| kind | allowed |
|---|---|
| stratum | `open`, `partial`, `closed` |
| family | `open`, `partial`, `excluded`, `counterexample`, `near-miss`, `survey` |
| result | `proved`, `conditional`, `formalized`, `obstruction`, `modular`, `audit`, `retracted` |
| method | `active`, `limited`, `failed`, `untested` |
| reference | `read`, `partial`, `snippet-only`, `unread` |
| question | `open`, `partial`, `answered` |
| plan | `draft`, `active`, `superseded` |

**Strong statuses** — `family: excluded|counterexample|near-miss`, `result: proved|formalized|
obstruction|modular|audit`, `question: answered` — require a declared `support:`; family cards
additionally require a `settled_by` edge to a result card. `support: code` requires an evidence path
under `checks/`; `support: text` says the argument is in the card; `support: none` is allowed and
triggers a warning, so it is a deliberate admission rather than an oversight.

## Relations

| relation | from | to | meaning |
|---|---|---|---|
| `part_of` | family, question, result, plan, stratum | stratum, family, question, plan | containment / sub-case |
| `reduces_to` | family, result | family, method | exact transport |
| `settled_by` | family, question | result | the result that settles it, in its scope |
| `attacks` | method, question, plan | family, question | live approach |
| `blocked_by` | method, family, question | result | an obstruction deciding it |
| `uses` | result, method, plan | method, result, reference | dependency |
| `supersedes` | result, family | result, family | replaces the older statement |
| `equivalent_to` | family, result | family, result | exact correspondence |
| `distinct_from` | result, family, question | result, family, question | reads alike, must not be merged; **needs the note** |

The `distinct_from` note is the schema's most project-specific rule. This corpus contains pairs that
are easy to swap and expensive to confuse — "(n−5,1⁵) with the repeated root at the centroid" versus
"with a simple centroid", "five monomials" versus "five distinct roots", the 2+1+1 witness shape
versus the five-term support theorem. A card that looks alike must say why it is not the same.

## Body

Free markdown. `[[fam/other-card]]` links to a card (also `[[id|text]]`); these become untyped
`mentions` edges, so backlinks work in Obsidian and in `catlas show`. Headings are collected into the
index for search; the first paragraph becomes the card summary in `index.json`.

Obsidian note: open `db/` as the vault root, so that `[[fam/x]]` resolves to `db/fam/x.md`.

## Check codes

| code | level | meaning |
|---|---|---|
| E001 | error | duplicate id |
| E002 | error | id/path mismatch |
| E003 | error | unknown prefix or kind/prefix mismatch |
| E004 | error | slug does not match the pattern |
| E005 | error | status not allowed for this kind |
| E006 | error | unresolved or self edge |
| E007 | error | unknown relation |
| E008 | error | relation used outside its domain/range |
| E009 | error | `distinct_from` without a note |
| E010 | error | `part_of` cycle |
| E012 | error | malformed tag |
| E015 | error | malformed date |
| E016 | error | body wikilink resolves to no card |
| E017 | error | `refs` entry missing |
| E018 | error | `refs` entry is not a reference card |
| E027 | error | `support` not one of code/text/none |
| E028 | error | `support: code` without an evidence path under `checks/` |
| E029 | error | a link or `url` that is not http(s) |
| E021 | error | evidence sha256 mismatch |
| E022 | error | bad evidence `status` |
| E023 | error | `support: code` without evidence |
| E024 | error | excluded/proved family without `settled_by` |
| E025 | error | `supersedes` cycle |
| E026 | error | evidence path absent (not marked external) |
| W001 | warn | empty body |
| W002 | warn | evidence path absent (or external) |
| W003 | warn | disconnected component |
| W004 | warn | isolated card |
| W005 | warn | family card with no `part_of` |
| W010 | warn | non-schema front-matter key (use `x-`) |
| W011 | warn | duplicate tags |
| W012 | warn | `updated` precedes `created` |
| W013 | warn | reference card with no `url:` |
| W014 | warn | strong status with `support: none` — nothing here backs it |

`catlas check --strict` turns warnings into errors. CI enforces the same through `Pkg.test()`, which
fails on any warning.
