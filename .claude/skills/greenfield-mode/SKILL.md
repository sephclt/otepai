---
name: greenfield-mode
description: Start a new project from a requirements discussion. Initialize local Git, compare two implementations using unit tests, refine the winner and integrate locally. Use for a new app without an existing implementation.
disable-model-invocation: true
argument-hint: "<project idea and target directory>"
---

## Overview

User request: $ARGUMENTS

Use this flow when starting from an idea or empty project. The workflow files in `.claude/` alone do not count as an existing application. The main agent takes the user from requirements to a locally integrated first implementation. Build and unit-test evidence determines readiness for integration. App behavior that requires driving a running system remains unverified.

## Operating rules

- Coordinate in the main Claude Code session. Read the linked stage files with Read, resolving relative paths from `${CLAUDE_SKILL_DIR}`. Slash names within this flow identify instructions to read and apply for the specified phase. Do not launch nested workflows. Use AskUserQuestion for unresolved requirements.

- Pass `greenfield-mode` through every handoff, including refinements. Resolve links from the installed workflow even when the target directory is empty. The main agent owns discussion, Git initialization, scoring, decisions, integration, cleanup and reporting.
- Keep Git local throughout, including workers. Never configure remotes, contact Git hosting, fetch, push, publish or create pull requests. Preserve existing user files and Git settings.
- Only the architect may create skeletons during design. Assigned workers edit candidate implementation and tests, inside their own worktrees. During the optional review, the detective may directly delete unnecessary comments. The main agent validates those edits and may directly apply trivial follow-up fixes.
- Skip application launch, UI driving, end-to-end verification and verifier generation. Never report deferred runtime criteria as passing. Keep the same requirements, behavioral test cases and frozen rubric across both designs.

## Workflow

1. **Discuss before writing.** Read any supplied brief. Ask the user a short round of targeted questions and wait for answers before creating files or initializing Git. Cover the intended user and outcome, a concrete input and expected output, first-release scope and exclusions, interface and platform, data retention, failure behavior and technical constraints. Skip answered questions. Follow up on material gaps, summarize agreed requirements and distinguish assumptions from explicit rules. Establish the target directory and project name.
2. **Establish a local baseline.** Inspect the target, including hidden files, Git root, HEAD, status and remotes. Avoid accidentally adopting a parent repository. Clarify ambiguous targets, existing applications or unrelated history before proceeding. Create a missing target directory. For a fresh standalone target run `git init -b main` there. Reuse an appropriate local repository on resume. If HEAD is unborn, use `git commit --allow-empty --only -m "Initialize local project"` to create an empty baseline without staging user files. If identity is missing, use command-scoped local author settings. Confirm the baseline commit, preserved index and absence of remotes. Never reinitialize or disconnect an existing remote.
3. **Design — [architect](../architect/SKILL.md).** Pass the discussion summary and baseline to `/architect`. Create the feature branch, shared spec at `.agents/artifacts/design/<slug>/spec.yaml`, two worktrees and skeletons. Require a nonempty unit-test plan with stable IDs and concrete expected results. Separate deferred runtime observations from unit-testable behavior.
4. **Freeze scoring — [judge](../judge/SKILL.md).** Explicitly invoke only the rubric phase of `/judge`. Freeze the greenfield weights and mandatory behaviors before seeing results. Save `rubric.yaml` under `.agents/artifacts/judgment/<slug>/<run-id>/` in the originating checkout.
5. **Implement — [implement](../implement/SKILL.md).** Dispatch one worker per candidate in parallel. Require build tooling, runnable unit suites and per-case evidence. Collect commands, exits, test names, observed results, skipped cases and source snapshots.
6. **Select — [judge](../judge/SKILL.md).** Resume `/judge`. Independently run both unit suites and review the assertions against the shared examples. Save scores, evidence and eligibility in `judgment.yaml`. Without one eligible winner, retain worktrees and report the blocker.
7. **Refine — [minmax](../minmax/SKILL.md).** Invoke `/minmax` for the winner. Route accepted improvements through its worker with corresponding tests. Reassess material eligibility or ranking changes using the frozen rubric.
   - **Optional review before the final build and unit tests.** The main agent decides whether to run [/anti-comment](../anti-comment/SKILL.md) on the winner. Consider unexplained suppressions, stale comments or workaround-heavy changes. If invoked, review the detective’s deletions and follow its workflow triage rules before further fixes. Record the decision and outcomes in the judgment. Resume only on the updated snapshot.
8. **Final build and unit tests.** On the exact final snapshot, build and run the complete unit suite twice from clean test state. Require successful builds, nonempty suites, consistent passes and an assertion for every mandatory case. Missing, flaky, skipped or failing mandatory cases block integration. Route fixes to the winner's worker, then repeat affected stages. Save commands, logs, source hashes and remaining runtime risks under the judgment run’s `unit-tests/` directory. Exclude `.agents/artifacts/` from source hashes and commits.
9. **Integrate, clean up and report — main agent.** Read and apply only the automatic integration, cleanup and reporting steps (7–9) of [feature-mode](../feature-mode/SKILL.md), using step 8's build and unit-test evidence in place of an app verification PASS. Fast-forward the local feature branch, rerun build and unit tests, archive evidence and clean up safely. Report the local branch, commits, spec, rubric, verdict, per-case results and deferred runtime checks. Skip app verification and its report-driven redesign cycle.
