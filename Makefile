.PHONY: format format-check lint lint-check

format:
	git diff --staged --name-only --diff-filter=ACMR -z -- '*.py' '*.pyi' | xargs -0 -r uv run ruff format
	uv run dprint fmt --staged --allow-no-files
	git diff --staged --quiet -- Makefile || uv run mbake format Makefile

format-check:
	uv run ruff format --check .
	uv run dprint check
	uv run mbake format --check Makefile

lint:
	git diff --staged --name-only --diff-filter=ACMR -z -- '*.py' '*.pyi' | xargs -0 -r uv run ruff check --fix --
	uv run pyright
	git diff --staged --quiet -- Makefile || uv run mbake validate Makefile

lint-check:
	uv run ruff check .
	uv run pyright
	uv run mbake validate Makefile

.PHONY: test test-unit test-integration coverage

test:
	uv run pytest

test-integration:
	uv run pytest -m integration

test-unit:
	uv run pytest -m unit

coverage:
	uv run pytest -m unit --cov --cov-report=term --cov-report=xml --cov-report=html

.PHONY: clean check build publish publish-test

clean:
	rm -rf build/ dist/ htmlcov/ coverage.xml .coverage .pytest_cache/ .ruff_cache/

check: format-check lint-check test

build:
	uv build

publish:
	uv publish

publish-test:
	uv publish --publish-url https://test.pypi.org/legacy/

.PHONY: docs-serve docs-build

docs-serve:
	uv run --group docs mkdocs serve --dev-addr 0.0.0.0:8000

docs-build:
	uv run --group docs mkdocs build --strict
