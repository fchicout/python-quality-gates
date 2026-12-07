# 03 — Use Cases Template (Cockburn)

## UC-01: Primary Workflow Execution
- **Actor:** User / Automated Pipeline
- **Preconditions:** Environment synced (`uv sync --dev`); optional API keys loaded from env.
- **Main Flow:** Actor invokes CLI/API command; system validates inputs via `pydantic`, executes business logic, and emits structured output.
- **Exception Flow:** External failures or missing optional credentials degrade cleanly with explicit status/error reporting.
