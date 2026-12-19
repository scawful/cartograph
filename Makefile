.PHONY: install test lint format clean

VENV := .venv
PYTHON := $(VENV)/bin/python
PIP := $(VENV)/bin/pip

venv:
	python3 -m venv $(VENV)

install: venv
	$(PIP) install -e ".[dev]"

test:
	$(VENV)/bin/pytest tests/ -v

test-unit:
	$(VENV)/bin/pytest tests/ -v -m "not slow and not integration"

lint:
	$(VENV)/bin/ruff check cartograph/ tests/

format:
	$(VENV)/bin/ruff format cartograph/ tests/

clean:
	rm -rf $(VENV) build/ dist/ *.egg-info
	find . -type d -name __pycache__ -exec rm -rf {} +
