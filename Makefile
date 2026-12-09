JULIA ?= $(HOME)/.local/bin/julia

.PHONY: check strict build test docs clean

check:                       ## validate every card and the graph
	bin/catlas check

strict:                      ## treat warnings as errors (what Pkg.test, hence CI, enforces)
	bin/catlas check --strict

build:                       ## regenerate build/, docs/img and the browsable site
	bin/catlas build

test:                        ## Pkg.test(): parser, invariants, exporters
	$(JULIA) --project=. -e 'using Pkg; Pkg.test()'

docs:                        ## build the Documenter site locally
	$(JULIA) --project=docs -e 'using Pkg; Pkg.develop(path="."); Pkg.instantiate()'
	$(JULIA) --project=docs docs/make.jl

clean:
	rm -rf build docs/build
