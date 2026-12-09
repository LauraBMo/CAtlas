# Vendored JavaScript

Inlined into the browser page by `src/render.jl` (`VENDOR_JS`), in this order. Not edited.

| file | package | version | sha256 |
|---|---|---|---|
| `cytoscape.min.js` | [cytoscape](https://www.npmjs.com/package/cytoscape) `dist/cytoscape.min.js` | 3.35.0 | `71fa9ebec21a7ca2c40cff6aacc30d1f6464e363662ad4b2c197e1adc770cd94` |
| `cytoscape-dagre.min.js` | [cytoscape-dagre](https://www.npmjs.com/package/cytoscape-dagre) `dist/cytoscape-dagre.min.js` | 4.1.0 | `001b3542c717f2084177aa58b73879986c2d2406017fa63968980677c056f279` |

`cytoscape-dagre` 4.x bundles dagre v3, so there is no separate dagre file; the bundle carries no
dagre notice, hence `LICENSE-dagre` (text identical in dagre 0.8.5 and @dagrejs/dagre 3.1.1).

All three are MIT: `LICENSE-cytoscape`, `LICENSE-cytoscape-dagre`, `LICENSE-dagre`.

To update: `npm pack cytoscape@<v> cytoscape-dagre@<v>` in a scratch directory, copy the two `dist/`
files and the `LICENSE` files here, and refresh this table.
