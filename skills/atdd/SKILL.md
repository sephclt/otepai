---
name: atdd
description: Develop a feature or bugfix using Acceptance Test-Driven Development. Use after a design document is approved — orchestrates the `tester` and `implementer` subagents test-first until green.
---

# ATDD

Develop an approved feature or bugfix using Acceptance Test-Driven Development. You orchestrate two subagents — `tester` and `implementer` (both Sonnet) — that build it test-first.

## Where the documents are (authoritative)

These paths take precedence over any location mentioned in the task prompt. Read them before starting.

- **Design doc:** `.claude/docs/design/{feature_name, bugfix_name}/`, or `.claude/docs/design/{project_name}/{feature_name, bugfix_name}/` — `FEATURE-DESIGN.md` for a feature, `BUGFIX-DESIGN.md` for a bugfix. The §6.1 acceptance criteria (Given/When/Then) — and, for a bugfix, the reproduction steps — are what the tests are written against.
- **Dynamic docs:** in the same per-feature/bugfix folder — `PROGRESSION.md` (running log of progression), `TASKS.md`, `HANDOFF.md` (current snapshot), `DECISIONS.md`, `DISCUSSIONS.md`.

The subagents keep `PROGRESSION.md` and `HANDOFF.md` up to date as the work progresses; you (the orchestrator) keep `TASKS.md` statuses current as the cycles run — the subagents must not edit `TASKS.md`.

## Roles

- **`tester`** — writes the unit tests and runs every command related to unit testing.
- **`implementer`** — writes the code and runs every command related to coding (build, run, lint, install deps, etc.).

Neither crosses into the other's job: the tester does not write implementation code, and the implementer does not write the tests.

## Delegating in Claude Code

Subagents run in their own fresh context and return one final report — they cannot talk to you or to each other mid-task. Two consequences you must handle:

- **Every delegation prompt carries its own context:** the design doc path, the relevant section IDs (§6.1, §5, §7, §10), the task IDs from `TASKS.md`, the current state from `HANDOFF.md`, and any open `DISCUSSIONS.md` entries. Never assume the subagent remembers a previous spawn.
- **You are the relay:** the two coordinate through `DISCUSSIONS.md` on disk plus your prompts — take each one's report and questions into the next spawn's prompt, and keep the cycle going until the tests pass.
- **Sequential, not parallel:** tester → implementer → tester. Do not spawn both at once on the same files.

## Workflow

1. **Tester writes failing tests first.** Delegate to the `tester` to turn the §6.1 acceptance criteria into unit tests, run them, and confirm they fail — no implementation exists yet. For a bugfix, the failing test reproduces the bug.
2. **Implementer writes the code.** Delegate to the `implementer` to write the implementation (or the fix) that makes those tests pass, running whatever coding commands it needs. Pass the tester's report and its `DISCUSSIONS.md` entries.
3. **Tester validates.** Delegate to the `tester` again to run the tests and validate the code. If anything fails, keep relaying between the `implementer` and the `tester` until the tests pass and the acceptance criteria are met.

Anything either one flags — a design concern, a host-only command, missing tooling — is yours to resolve or take to the human, never theirs to work around.

## Summary report

When development is complete and the tests pass, you (the orchestrator main agent) send the user a summary report covering:

- What was implemented (the feature or the fix).
- Which acceptance criteria are covered.
- The final test results.
