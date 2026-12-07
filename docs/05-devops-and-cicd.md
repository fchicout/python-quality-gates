# 05 — DevOps, CI/CD & Python Quality Gates

**Standard:** Local-first parity (`scripts/ci-local.sh`) + Forgejo/GitHub Actions + `uv` + SemVer.

## 1. Branching Strategy (Git Flow)

```text
main (Protected releases tagged vX.Y.Z)
  ▲
  │ (Pull Request with green Quality Gates)
develop (Integration branch)
  ▲
  ├── feature/US-01-...
  └── fix/...
```

## 2. Quality Gate Blocks (`scripts/ci-local.sh`)

| Block | Tools & Checks | Failure Condition |
| :--- | :--- | :--- |
| **`hygiene`** | `ruff format --check .`, hardcoded secret pattern scan | Unformatted code or secret match |
| **`analysis`** | `ruff check .`, `mypy src` (`strict = true`), `bandit -q -r src`, `pip-audit --local` | Lint, type, SAST, or vulnerable dependency error |
| **`test`** | `pytest --cov=<pkg> --cov-branch --cov-fail-under=85` | Failing tests or branch coverage $< 85\%$ |
| **`build`** | `uv build --clear` | Wheel/sdist build failure |

## 3. Semantic Versioning (SemVer)
- `0.1.0`: Initial Milestone 1 vertical slice with full quality gates.
- `0.x.0`: Subsequent feature milestones.
- `1.0.0`: Production release.
