JULIA ?= $(HOME)/.local/bin/julia

.PHONY: check strict build test sync docs clean

check:                       ## validate every card and the graph
	bin/catlas check

strict:                      ## treat warnings as errors (CI mode inside the project)
	bin/catlas check --strict

build:                       ## regenerate build/, docs/img and the browsable site
	bin/catlas build

test:                        ## Pkg.test(): parser, invariants, exporters, sync
	$(JULIA) --project=. -e 'using Pkg; Pkg.test()'

sync:                        ## re-read the project's run tree into data/reports.tsv
	bin/catlas sync

docs:                        ## build the Documenter site locally
	$(JULIA) --project=docs -e 'using Pkg; Pkg.develop(path="."); Pkg.instantiate()'
	$(JULIA) --project=docs docs/make.jl

clean:
	rm -rf build docs/build
