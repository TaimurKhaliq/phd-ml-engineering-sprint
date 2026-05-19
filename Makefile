UV ?= $(shell command -v uv 2>/dev/null || echo $(HOME)/.local/bin/uv)

.PHONY: help setup run test lint format typecheck check notebook

help:
	@echo "Available targets:"
	@echo "  setup      Sync project dependencies"
	@echo "  run        Run the CLI"
	@echo "  test       Run pytest"
	@echo "  lint       Run ruff checks"
	@echo "  format     Format Python files with ruff"
	@echo "  typecheck  Run mypy"
	@echo "  check      Run lint, typecheck, and tests"
	@echo "  notebook   Start Jupyter Lab"

setup:
	$(UV) sync --dev

run:
	$(UV) run python main.py

test:
	$(UV) run pytest

lint:
	$(UV) run ruff check .

format:
	$(UV) run ruff format .

typecheck:
	$(UV) run mypy main.py tests

check: lint typecheck test

notebook:
	$(UV) run jupyter lab
