---
name: feature-mode
description: Run the full project workflow for a feature or bugfix when the user requests feature mode or end-to-end candidate comparison and integration. Coordinate design, parallel implementation, app-specific verification, judging and automatic winner integration.
---

## Overview

The main agent takes one feature or bugfix from a shared specification through two competing implementations to a tested winner on a feature or bugfix branch. Use this flow only when the user requests the full workflow. A request for one stage stays within that stage.

Example: `$feature-mode Add a keyboard shortcut for reviewing answers.`

## Operating rules

- The main agent owns orchestration, the rubric, scoring, minmax and integration. Only implementation workers edit candidate code. Keep each worker in its assigned worktree.
- Read the project-local skill for each stage and follow its instructions. Resolve skills relative to this file, including explicitly invoked skills omitted from automatic discovery. This flow explicitly calls `$judge` in steps 2 and 5. Neither design nor implementation triggers judging independently.
- Use one spec, baseline and frozen rubric for all candidates. Keep evidence separate by worktree and source snapshot. Never reuse results after relevant changes or treat missing evidence as a pass.
- Preserve user edits. Never merge into main, push, or remove unrelated worktrees. If blocked, preserve the current work and report the exact blocker. On resume verify recorded paths, branches, snapshots and artifacts before repeating only stale or incomplete work.

## Workflow

1. **Design — [architect](../architect/SKILL.md).** Pass the request and user rules to `$architect`. Trace affected systems, clarify material gaps, create the integration branch and write `designs/<slug>/spec.yaml`. Confirm two distinct prototypes, their worktree assignments, acceptance IDs and unit-test scenarios. Return control to the main agent.
2. **Freeze scoring — [judge](../judge/SKILL.md).** Explicitly invoke only the rubric phase of `$judge` before implementation results are visible. Record common scenarios, fixed weights and any justified dynamic categories. Save the rubric path for step 5. Do not score or integrate yet.
3. **Build — [implement](../implement/SKILL.md).** Invoke `$implement` with the spec and both designs. Dispatch one worker per worktree in parallel. Collect changed files, unit-test results and blockers. Wait for all workers to finish before independent verification.
4. **Verify — `$verify-<app-name>`.** Resolve the verifier from the project's app identity. For Otepai use [verify-otepai](../verify-otepai/SKILL.md) for both layouts. Run it separately for each assigned checkout with the same contract and the appropriate harness. Retain each YAML report and evidence. If the verifier is missing, identify the gap and offer `$create-verify-skill`. Route reproducible defects back through `$implement` for the affected candidate, then rerun affected checks. Record unresolved failures honestly.
5. **Decide and integrate — [judge](../judge/SKILL.md).** Explicitly resume `$judge` with the frozen rubric, spec, candidate snapshots, unit tests and verification reports. Score the implementations and evaluate transferable strengths from every alternative. If refinement was requested, route accepted changes through steps 3–4 for the winner and rescore before integration. Preserve the original verdict. With one eligible final winner, follow the judge's automatic commit, evidence archival, merge, regression testing and cleanup procedure. Leave worktrees intact when the decision is blocked.
6. **Report.** Give the winner and rationale, comparative scores, minmax decisions, verification results, integration branch and commit, cleanup status and remaining risks. Link the spec, rubric, judgment and durable evidence after cleanup.
