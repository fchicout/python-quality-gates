# 00 — Architecture Frontier & ADRs (Python)

## C4 Context & Boundaries
- **System Boundary:** Package under `src/<package_name>/` exposing typed domain models (`pydantic`), async/sync I/O adapters, and a CLI or HTTP entrypoint.
- **External Dependencies:** Isolated behind adapter interfaces (`Protocol` / ABC) so unit tests remain 100% deterministic and offline-capable (`respx` / `pytest`).

## Baseline Architectural Decision Records (ADRs)
- **ADR-01 (`uv` + `pyproject.toml`):** Single declarative manifest and lockfile (`uv.lock`) for reproducible local and CI environments.
- **ADR-02 (`src/` Layout):** Prevents accidental imports of unbuilt working-tree packages during `pytest`.
- **ADR-03 (Strict Typing & Static Security):** `mypy --strict` + `ruff` + `bandit` enforced as blocking gates before merge.
