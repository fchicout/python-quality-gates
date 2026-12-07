# Software Engineering Documentation Suite — Python Quality Gates

This `docs/` suite mirrors [`java-spring-quality-gates`](https://github.com/fchicout/java-spring-quality-gates) and standardizes the workflow for **Python 3.12+** projects from inception through CI/CD release.

---

## Reading & Authoring Order

1. [`01-project-charter.md`](01-project-charter.md) — **Why:** Problem statement, In/Out scope, stakeholders, SMART goals.
2. [`04-user-stories.md`](04-user-stories.md) — **Backlog:** INVEST User Stories (`US-*`) with Given/When/Then criteria.
3. [`00-architecture-frontier.md`](00-architecture-frontier.md) — **Architecture:** C4 boundaries, service contracts, and ADRs.
4. [`02-software-requirements-specification.md`](02-software-requirements-specification.md) — **Specification:** Functional (`REQ-*`) and non-functional (`NFR-*`) requirements.
5. [`03-use-cases.md`](03-use-cases.md) — **Flows:** Cockburn use cases (`UC-*`) with alternate & exception flows.
6. [`05-devops-and-cicd.md`](05-devops-and-cicd.md) — **Pipeline:** Git Flow, `uv`, `ruff`, `mypy`, `bandit`, `pip-audit`, `pytest --cov`, `scripts/ci-local.sh`, Forgejo/GitHub Actions, SemVer.
7. [`08-bootstrap-plan.md`](08-bootstrap-plan.md) — **Setup:** Standard `src/` Python repository layout and bootstrap commands.
