.PHONY: setup

setup:
	git config --local core.hooksPath .githooks
	uv sync

.PHONY: format lint

format:
	git diff --staged --name-only --diff-filter=ACMR -z -- '*.py' '*.pyi' | xargs -0 -r uv run ruff format
	uv run dprint fmt --staged --allow-no-files
	git diff --staged --quiet -- Makefile || uv run mbake format Makefile

lint:
	git diff --staged --name-only --diff-filter=ACMR -z -- '*.py' '*.pyi' | xargs -0 -r uv run ruff check --fix --
	uv run pyright
	git diff --staged --quiet -- Makefile || uv run mbake validate Makefile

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

check: format lint test-unit

build:
	uv build

publish:
	uv publish

publish-test:
	uv publish --publish-url https://test.pypi.org/legacy/
