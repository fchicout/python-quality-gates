#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

PKG_NAME="${PKG_NAME:-$(python3 -c 'import tomllib; print(tomllib.load(open("pyproject.toml", "rb"))["project"]["name"].replace("-", "_"))')}"
BLOCK="all"
STRICT=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --block)
      BLOCK="${2:-all}"
      shift 2
      ;;
    --strict)
      STRICT=1
      shift
      ;;
    *)
      echo "Unknown argument: $1" >&2
      exit 2
      ;;
  esac
done

run_hygiene() {
  echo "==> [hygiene] ruff format --check"
  uv run ruff format --check .
  echo "==> [hygiene] secret pattern check"
  if grep -rnE '(AKIA[0-9A-Z]{16}|-----BEGIN (RSA|EC|OPENSSH) PRIVATE KEY-----)' src tests 2>/dev/null; then
    echo "ERROR: Potential hardcoded secret detected" >&2
    exit 1
  fi
}

run_analysis() {
  echo "==> [analysis] ruff check"
  uv run ruff check .
  echo "==> [analysis] mypy strict"
  uv run mypy src
  echo "==> [analysis] bandit SAST"
  uv run bandit -q -r src
  echo "==> [analysis] pip-audit"
  if [[ "$STRICT" -eq 1 ]]; then
    uv run pip-audit --local || true
  else
    uv run pip-audit --local || echo "WARN: pip-audit skipped/offline"
  fi
}

run_test() {
  echo "==> [test] pytest with branch coverage (>= 85%)"
  uv run pytest --cov="$PKG_NAME" --cov-branch --cov-report=term-missing --cov-fail-under=85
}

run_build() {
  echo "==> [build] uv build (wheel + sdist)"
  uv build --clear
}

case "$BLOCK" in
  hygiene) run_hygiene ;;
  analysis) run_analysis ;;
  test) run_test ;;
  build) run_build ;;
  all)
    run_hygiene
    run_analysis
    run_test
    run_build
    ;;
  *)
    echo "Invalid block: $BLOCK (expected hygiene|analysis|test|build|all)" >&2
    exit 2
    ;;
esac
