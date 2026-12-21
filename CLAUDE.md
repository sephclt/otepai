# CLAUDE.md

This project runs a multi-agent ATDD workflow. The main session is the **`orchestrator`**; the work is done by four subagents: `architect` (Opus), `implementer` (Sonnet), `tester` (Sonnet), `verifier` (Opus).

## Entry point

For any feature, scaffold, or bugfix that should go through the full pipeline, invoke the **`/orchestrate`** skill. It sequences: design (`/scaffold`, `/feature`, `/bugfix`) → develop (`/atdd`) → generate verification (`/create-verify`) → verify (`/verify-{feature_name, bugfix_name}`).

Conversational helpers: `/discuss`, `/how`, `/why`.

## Where documents live

- Design and dynamic documents: `.claude/docs/design/{feature_name, bugfix_name}/` or `.claude/docs/design/{project_name}/{feature_name, bugfix_name}/`.
- Templates: `.claude/templates/` — `design/` (`FEATURE-DESIGN.md`, `BUGFIX-DESIGN.md`, `SCAFFOLD-DESIGN.md`), `dynamic/` (`TASKS.md`, `DISCUSSIONS.md`, `DECISIONS.md`, `PROGRESSION.md`, `HANDOFF.md`), `problem/PROBLEM.md`.
- Verification output: `EVIDENCE/` and `VERIFICATION.md` beside the feature/bugfix's dynamic docs.
- Generated verification skills: `.claude/skills/verify-{feature_name, bugfix_name}/SKILL.md`.

## Ownership

- The `architect` authors the design and dynamic documents; the `orchestrator` maintains `TASKS.md` statuses. Subagents must not edit `TASKS.md`.
- Subagents never edit the workflow itself: `.claude/agents/`, `.claude/skills/`, `.claude/templates/`, `.claude/settings*.json`.
- The `verifier` writes only `EVIDENCE/` files and `VERIFICATION.md`, and never fixes anything — a failing criterion is a finding in its report.

## Sandbox stance

This session most likely runs inside a sandbox. Host-only commands, denied permission prompts, blocked network access, and missing tooling are **human decisions**: report them, never install, bypass, or loosen anything to get past them. A criterion that cannot be verified in the sandbox is reported as "could not be verified, and why" — never forced to pass, never silently skipped.
