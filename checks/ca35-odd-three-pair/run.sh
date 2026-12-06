#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
julia="${JULIA:-julia}"
"$julia" --startup-file=no --project=. -e 'using Pkg; Pkg.instantiate()'
"$julia" --startup-file=no --project=. verify.jl
