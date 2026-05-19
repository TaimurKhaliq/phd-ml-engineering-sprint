# PhD ML Engineering Sprint

A small Python 3.11+ project for working through machine learning engineering foundations:
math, ML from scratch, deep learning, transformers, ML systems, and a capstone.

The repo is intentionally simple right now:

- Python CLI entry point in `main.py`
- Dependency management with `uv`
- Testing with `pytest`
- Linting and formatting with `ruff`
- Type checks with `mypy`
- Experiment notes in `reports/`

## Setup

```bash
source "$HOME/.local/bin/env"
make setup
```

## Common Commands

```bash
make run
make test
make lint
make format
make typecheck
make check
```

## Project Map

```text
math/
ml_from_scratch/
deep_learning/
transformers/
ml_systems/
capstone/
reports/
```

Use `reports/experiment_log_template.md` for experiment notes.
