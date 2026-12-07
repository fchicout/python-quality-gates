# Python Quality Gates — Architecture Patterns, Constraints & DevSecOps

Standardized engineering workflow, documentation suite, and local-first CI/CD quality gates for **Python 3.12+** applications and CLI tools (`uv`, `ruff`, `mypy`, `bandit`, `pip-audit`, `pytest --cov`).

Modeled after [`java-spring-quality-gates`](https://github.com/fchicout/java-spring-quality-gates) and adapted to real-world Python development with **Forgejo Actions** and **GitHub Actions** parity via `scripts/ci-local.sh`.

---

## Traceability Chain

```text
01-project-charter.md (Why & Scope)
  └── 02-software-requirements-specification.md (REQ-* / NFR-*)
        └── 03-use-cases.md (UC-*)
              └── 04-user-stories.md (US-* with Given/When/Then)
                    └── Issues / Pull Requests (feature/US-*)
                          └── scripts/ci-local.sh + CI Quality Gates
```

## Contents

- [`docs/`](docs/README.md) — Standardized software engineering templates (`00`–`05`, `08`).
- [`scripts/ci-local.sh`](scripts/ci-local.sh) — Single source of truth for `hygiene`, `analysis`, `test`, and `build` gate blocks.
- [`.forgejo/workflows/ci.yml`](.forgejo/workflows/ci.yml) & [`.github/workflows/ci.yml`](.github/workflows/ci.yml) — CI pipelines invoking `scripts/ci-local.sh`.
- [`templates/pyproject.toml`](templates/pyproject.toml) — Baseline `uv` + `hatchling` + `ruff` + `mypy` (`strict`) + `pytest` + `coverage` configuration.
