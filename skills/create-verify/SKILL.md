---
name: create-verify
description: Generate a custom verification skill (/verify-{feature_name, bugfix_name}) for a feature or bugfix, to verify the changes work exactly as designed, developed, and tested. Use after development is green.
---

# Create Verify

## Overview

This skill is a generator (a template). For a feature or bugfix that has been designed (`architect`), developed (`implementer`), and tested (`tester`), it produces a custom verification skill specific to it: `/verify-{feature_name, bugfix_name}`, written to `.claude/skills/verify-{feature_name, bugfix_name}/SKILL.md`.

Unlike the OpenCode layout there is no `verify/` grouping folder: Claude Code derives the command from the skill's own directory name, so every generated skill sits flat directly under `.claude/skills/`.

When invoked, the generator:

1. Reads the target's authoritative documents under `.claude/docs/design/{feature_name, bugfix_name}/` (or `.claude/docs/design/{project_name}/{feature_name, bugfix_name}/`): the design doc (`FEATURE-DESIGN.md` for a feature, `BUGFIX-DESIGN.md` for a bugfix) — especially the acceptance criteria (§6.1), constraints (§7), and scenarios (§5) — plus the dynamic docs (`TASKS.md`, `PROGRESSION.md`, `HANDOFF.md`, `DECISIONS.md`, `DISCUSSIONS.md`). This is the record of what was designed, developed, and tested.
2. Understands the repository: how to run the project locally, whether a subagent can control it programmatically, and what evidence can be captured.
3. From that, generates a tailored verification skill and writes it to `.claude/skills/verify-{feature_name, bugfix_name}/SKILL.md`, so it can be invoked as `/verify-{feature_name, bugfix_name}`.
4. Tells the `orchestrator` to invoke the generated skill first as a test run — proving it works end-to-end and that its cleanup never touches the captured evidence.

The generated `/verify-{feature_name, bugfix_name}` skill exists to verify that the changes made work **exactly** as they were designed, developed, and tested — re-checking the implementation against its acceptance criteria, constraints, and scenarios, and confirming the tests that were written actually cover and pass them. For isolation, it directs the orchestrator to delegate to the `verifier` subagent with the instructions passed in the prompt, so the verification runs in its own context.

## Understand the repository

Do this before generating anything. Keep two things apart: running the tests, and running the project. Verification needs the real thing running, not only the test suite.

### 1. How to run the project locally

Read the project's `README.md` first — the `architect` or the `implementer` embeds run instructions there — and cross-check the design doc §9 (Environment and commands). Extract the exact setup, build, and run commands.

### 2. Can a subagent control the project programmatically?

Look for harnesses the project already has first — test harnesses and fixtures (the `tester`'s work), driver scripts, dev/run targets (`Makefile`, `package.json` scripts, task runners), compose files — and reuse them; avoid making your own. Then classify the project's interface and decide how a verifier can drive it without a human:

- CLI → arguments, piped stdin, exit codes.
- TUI → `tmux` (send-keys to type, capture-pane to read the screen) or `expect`.
- HTTP service → start in the background, drive with `curl`.
- Library → small driver scripts (e.g. `go run`, `node -e`).
- Browser UI → headless-browser tooling, only if installed; otherwise fall back to the HTTP level.
- Desktop GUI → not controllable in the sandbox; fall back to the tests and mark for human verification.

Probe which tools actually exist in the environment (`tmux`, `curl`, headless-browser tooling, …) — do not assume. A `verifier` subagent drives everything through its `Bash` tool, so each recipe must be expressible as shell commands; anything needing a tool Claude Code does not have is a gap to flag, not to invent around.

### 3. Can evidence be captured?

The sandbox is headless, and evidence persists only if written to files. Determine which evidence forms are actually feasible:

- Command output and exit codes (stdout/stderr of runs and builds).
- HTTP responses (status, headers, body) for services.
- Terminal screen captures as text frames for TUIs (`tmux capture-pane`, `script`).
- Files the app writes (logs, databases, rendered artifacts).
- Screenshots only if headless-browser tooling is installed; the agent can then read the image from disk.

Record the exact capture commands. If a tool needed for capture is missing, do not install it silently — flag it to the `orchestrator`.

### Bake it into the generated skill

The generated `/verify-{feature_name, bugfix_name}` skill must contain the answers: the exact run commands, the control recipe, and the evidence-capture commands, so the verifier never has to guess or rediscover them. This matters more in Claude Code than elsewhere: the `verifier` subagent starts with a fresh context and only knows what its prompt carries, so the generated skill must be self-contained enough to be handed over wholesale.

## What to put in the generated skill

The generated `/verify-{feature_name, bugfix_name}` SKILL.md must be concrete — exact commands, real paths, and the actual recipes discovered while understanding the repository above. No placeholders or generic advice.

Its frontmatter must satisfy Claude Code's rules:

- `name`: `verify-{feature_name, bugfix_name}`, and it MUST match the skill's directory name exactly. Only lowercase letters, numbers, and single hyphens — sanitize the feature name (no underscores, no capitals, no leading/trailing hyphen), e.g. `feat-001-foundation` → `verify-feat-001-foundation`.
- `description`: what it verifies and when to use it, e.g. "Verify that {feature_name, bugfix_name} works exactly as designed, developed, and tested. Use after development of {feature_name, bugfix_name} is complete." Keep it under 1024 characters.

For isolation, the body must open with a directive to delegate to the `verifier` subagent (Opus) and pass the five sections below **in the delegation prompt** — the `verifier` executes them in its own context and returns the report. The agent that loads the generated skill never runs the verification directly. The body then consists of these five sections:

### 1. Launch

How to launch the project locally for verification:

- The exact setup, build, and run commands (from `README.md` and the design doc §9), including how to start long-running instances in the background.
- Any seeding or fixtures needed first: seed data, migrations, config files, environment variables.

### 2. Drive

How to control the project programmatically during verification:

- The control recipe for its interface — existing harnesses first (test harnesses and fixtures, driver scripts, dev/run targets); avoid making a new one. Fall back to raw control (CLI arguments and piped stdin, `tmux send-keys` sequences, `curl` calls, driver scripts) only when no harness exists, and use only tools that were probed to exist.
- How each acceptance criterion (§6.1) and scenario (§5) maps to concrete drive steps.

### 3. Evidence

What to capture, how, and where to store it:

- Per criterion, expected vs observed: command output and exit codes, terminal screen frames, HTTP responses, files the app writes.
- The exact capture commands.
- Where evidence is stored on disk — the transcript is ephemeral, so evidence must be written to files. Default: an `EVIDENCE/` folder beside the feature/bugfix's dynamic docs. Give the absolute-from-repo-root path, since the `verifier` writes only there and to `VERIFICATION.md`.

### 4. Cleanup

After verification, leave nothing running or lingering:

- Stop every launched instance (background servers, `tmux` sessions).
- Remove seeding, temporary files, and any state no longer required — but never delete the captured evidence.

### 5. Reporting

- Create a verification report: per acceptance criterion, pass/fail with pointers to the evidence files, plus anything that could not be verified and why. Persist it as `VERIFICATION.md` beside the feature/bugfix's dynamic docs.
- Return it to the `orchestrator` in the `verifier`'s final report — a Claude Code subagent cannot message the orchestrator mid-run, so the report is the channel.

## Test the generated skill

Writing the file does not complete generation. Tell the `orchestrator` to invoke `/verify-{feature_name, bugfix_name}` first as a test run. This trial proves the generated skill works end-to-end — the `verifier` delegation plus Launch, Drive, Evidence, Cleanup, Reporting — and specifically that Cleanup removes instances and seeding without touching the captured evidence in `EVIDENCE/` or the `VERIFICATION.md` report. If the test run surfaces a problem, fix the generated skill and re-test before it is used for real verification.

Note: a skill written during a session may not appear in the `/` menu immediately. If it does not, ask the human to restart the Claude Code session before the trial run — do not work around it by running the verification inline.
