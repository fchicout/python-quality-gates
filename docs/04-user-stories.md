# 04 — User Stories (INVEST)

- **US-01:** As a developer, I want a single command (`./scripts/ci-local.sh --block all`) to validate formatting, linting, types, security, tests, and packaging locally before opening a PR.
  - *Given* a clean or feature branch, *When* I run `./scripts/ci-local.sh --block all`, *Then* every gate block (`hygiene`, `analysis`, `test`, `build`) runs identically to CI.
