ALL_TARGETS = $(wildcard src/*.c) $(wildcard src/*.py) pyproject.toml setup.py
PYTHON = uv run python

##@ Utility

FMT_TITLE='\\033[7\;1m'
FMT_PRIMARY='\\033[36m'
FMT_END='\\033[0m'
.PHONY: help
help: ## Shows this help menu
	@printf -- "                               FAST-POLYLINE\n"
	@printf -- "---------------------------------------------------------------------------\n"
	@awk ' \
			BEGIN {FS = ":.*##"; printf "Usage: make ${FMT_PRIMARY}<target>${FMT_END}\n"} \
	    	/^[a-zA-Z0-9_-]+:.*?##/ { printf "  $(FMT_PRIMARY)%-30s$(FMT_END) %s\n", $$1, $$2 } \
			/^##@/ { printf "\n$(FMT_TITLE) %s $(FMT_END)\n", substr($$0, 5) } \
		' $(MAKEFILE_LIST)

.PHONY: console
console: ext ## Runs the Python REPL with fast_polyline
	$(PYTHON) -ic 'import fast_polyline'

.PHONY: test
test: ext ## Runs tests
	uv run pytest -q
	uv run python -m doctest README.md src/fast_polyline.py

.PHONY: test-debug
test-debug: ## Runs tests against an extension built with C asserts enabled
	CFLAGS=-UNDEBUG uv sync --reinstall-package fast_polyline
	uv run --no-sync pytest -q; status=$$?; uv sync --reinstall-package fast_polyline; exit $$status

.PHONY: format
format: ## Format python syntax
	uv run ruff format

.PHONY: bench
bench: ext ## Run the benchmark
	@$(PYTHON) perf/benchmark.py

.PHONY: bump
bump: ## Bump version and update changelog
	$(PYTHON) -m commitizen bump
	bin/generate_readme
	git add README.md
	git commit --amend --no-edit

README.md: bin/generate_readme bin/resources/README.md.in pyproject.toml perf/benchmark.py $(ALL_TARGETS)
	bin/generate_readme

##@ C extension

src/fast_polyline_ext.*.so: $(ALL_TARGETS)
	@uv sync --reinstall-package fast_polyline

.PHONY: ext
ext: src/fast_polyline_ext.*.so ## Compiles the C extension

.clangd:
	bin/generate_clangd

.PHONY: setup-clang
setup-clang: ## Setup clangd for C/C++ development
	bin/generate_clangd

.PHONY: clean
clean: ## Cleans compiled stuff
	rm -rf build dist **/*.egg-info **/*.so
