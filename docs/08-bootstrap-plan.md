# 08 — Bootstrap Plan: Python Repository Setup

## 1. Standard Directory Layout

```text
<your-python-project>/
├── .forgejo/workflows/ci.yml   # Forgejo Actions pipeline
├── .github/workflows/ci.yml    # GitHub Actions pipeline
├── docs/                       # Engineering & traceability suite
├── scripts/ci-local.sh         # Single source of truth for local & CI gates
├── src/<package_name>/         # Package source
├── tests/                      # Unit & integration tests
├── .gitignore
├── pyproject.toml              # uv, hatchling, ruff, mypy, pytest, coverage
└── README.md
```

## 2. Quick Bootstrap Commands

```bash
uv sync --dev
chmod +x scripts/ci-local.sh
./scripts/ci-local.sh --block all
```
