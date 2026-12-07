# 02 — Software Requirements Specification (Python)

## Functional Requirements
- **REQ-01:** Define explicit typed input/output contracts using `pydantic` v2 models.
- **REQ-02:** Provide deterministic CLI (`<pkg>` entrypoint) or HTTP API routes with structured JSON output.

## Non-Functional Requirements
- **NFR-01 (Code Hygiene):** 100% formatted with `ruff format` and zero `ruff check` violations.
- **NFR-02 (Type Safety):** `mypy --strict` passes with zero errors across `src/`.
- **NFR-03 (Security):** `bandit` SAST and `pip-audit` dependency vulnerability checks pass; zero hardcoded secrets.
- **NFR-04 (Test Coverage):** `pytest --cov-branch` achieves $\ge 85\%$ branch coverage with offline mocked external I/O.
