---
name: create-verify-skill
description: Generate or refresh a project-local verification skill named for the app for checking features and bugfixes against design contracts. Use when creating the verification workflow, not for running a single verification.
disable-model-invocation: true
---

When invoked directly, use this request: $ARGUMENTS

# Create a verification skill

## Discover before writing

1. Identify the target app, its users, entry points and observable interactions. Read project instructions, design contracts, docs, manifests, CI and relevant source. Locate the actual implementation, including worktrees referenced by a spec. Respect assigned workspace boundaries. Ask if multiple targets remain ambiguous.
2. Trace prerequisites, install, compile, build, test, launch, readiness, reset and shutdown as applicable. Check working directories, versions, environment variables, ports and fixtures. Prefer commands already used by the project. Distinguish commands you exercised from those only documented.
3. Inspect available tools and existing test harnesses. For each surface choose a repeatable way to drive real behavior and inspect results, such as browser automation, subprocess I/O, API requests or a library test runner. Name the actual tool, inputs, selectors or calls, waits and assertions. Use a fallback only if it observes the same contract.
4. Trace which evidence survives cleanup. Identify how to retain relevant logs, outputs, screenshots, state snapshots or diffs before temporary resources disappear. Check what existing tests actually assert.

## Generate

Write one project-local `.claude/skills/verify-<app-name>/SKILL.md`. Use Claude Code frontmatter with `disable-model-invocation: true`, accept the Claude Code positional input placeholder (a dollar sign followed by uppercase ARGUMENTS) for the contract and target, and show a slash-command example. Derive a stable lowercase kebab-case app name from project identity. Use one skill for variants of the same app. Preserve valid custom instructions on refresh. Include matching YAML frontmatter with a concrete name and project-specific description.

Write the following contract into the generated skill using the project's real paths, commands, tools and examples. Keep feature-specific expectations in the supplied design so the skill works for future changes.

- **Inputs.** Accept the feature or bugfix spec and target checkout. Resolve a design directory to its spec. Default to `.agents/artifacts/design/<slug>/spec.yaml`. Verify the selected branch and worktree against recorded assignments when present. Accept an inline contract for isolated workers. Ask for missing or contradictory expected behavior. Never infer correctness from the implementation.
- **Setup.** Record revision, local changes, tool versions and relevant configuration. Give exact build and launch steps, readiness checks, timeouts and cleanup. Isolate test data and services. Work within the assigned checkout and preserve user changes. Verify without fixing the product or rewriting expectations.
- **Checks.** Map every acceptance ID and applicable rule to setup, action, observable expectation, comparison and evidence. Include one worked mapping from this project. Exercise relevant failures and regressions. For bugs, reproduce the original failure on an available authorized baseline when feasible and repeat the same case on the fix. Disclose missing baseline evidence.
- **Evidence.** Always create a fresh private `.agents/artifacts/verify/<app-name>/<run-id>/` relative to the target checkout root. Substitute the concrete app name in the generated instructions. Store report.yaml, logs, probes, screenshots, captured downloads and other retained evidence together there. Redirect harness artifacts into that directory. Use run-relative evidence links and exclude `.agents/artifacts/` from source hashes and product changes. Preserve failed observations too. Redact secrets and personal data. Stop only services started by the run.
- **Result.** Require a machine-readable YAML report with run identity, target, contract source, commands, exit codes and one row per criterion containing id, expected, observed, evidence paths and status. PASS requires matching evidence for every required observation. FAIL means an observed mismatch. BLOCKED means missing evidence, unavailable tools or an unrun check. Overall FAIL wins, then BLOCKED. Never pass an empty contract or omit unresolved checks.

## Validate

Keep any retained generator validation evidence under `.agents/artifacts/create-verify-skill/<run-id>/`. Check the generated artifact paths, name, frontmatter, local references and command prerequisites. Dry-run one representative mapping with disposable fixtures where safe. Confirm a mismatched result would fail and a missing observation would block. Report the skill path, invocation, verified steps and remaining gaps. Do not claim a full feature verification from this smoke check.
