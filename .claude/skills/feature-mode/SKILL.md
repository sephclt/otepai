---
name: feature-mode
description: Run the full project workflow for a feature or bugfix when the user requests feature mode or end-to-end candidate comparison and integration. Coordinate design, parallel implementation, judging, minmax, final verification and automatic integration.
disable-model-invocation: true
argument-hint: "<feature or bugfix>"
---

## Overview

User request: $ARGUMENTS

The main agent takes one feature or bugfix from a shared specification through two competing implementations to a tested winner on a feature or bugfix branch. Use this flow only when the user requests the full workflow. A request for one stage stays within that stage.

Example: `/feature-mode Add a keyboard shortcut for reviewing answers.`

## Operating rules

- Coordinate in the main Claude Code session. Read the linked stage files with Read, resolving relative paths from `${CLAUDE_SKILL_DIR}`. Slash names within this flow identify instructions to read and apply for the specified phase. Do not launch nested workflows. Use AskUserQuestion for unresolved requirements.

- The main agent owns orchestration, the rubric, scoring, minmax, integration, cleanup and reporting.
- The assigned worker owns candidate edits. During step 1, `/architect` may create prototype skeletons in each candidate worktree, limited to types, signatures and module boundaries. Keep workers in their assigned worktrees. During the optional review, the detective may directly delete unnecessary comments. The main agent validates those edits and may directly apply trivial follow-up fixes.
- This flow explicitly calls `/judge` in steps 2 and 4 and `/minmax` only in step 5. Neither design nor implementation triggers judging independently.
- Use one spec per revision. Keep the baseline and frozen scoring rules consistent across revisions. Keep evidence separate by worktree and source snapshot. Never reuse results after relevant changes or treat missing evidence as a pass.
- Keep all workflow artifacts under `.agents/artifacts/` relative to the project root. Exclude this directory from source hashes, scoring diffs and commits. Preserve evidence for blocked runs in place until archived.
- Preserve user edits. Never merge into main, push, or remove unrelated worktrees. If blocked, preserve the current work and report the exact blocker. On resume verify recorded paths, branches, snapshots and artifacts before repeating only stale or incomplete work.

## Workflow

1. **Design — [architect](../architect/SKILL.md).** Pass the request and user rules to `/architect`. Trace affected systems and clarify material gaps. On the first pass create the integration branch and write `.agents/artifacts/design/<slug>/spec.yaml`. On failure follow the architect’s revision procedure with the same branch and baseline. Confirm two distinct prototype skeletons, their worktree assignments, acceptance IDs and unit-test scenarios. Return control to the main agent.
2. **Freeze scoring — [judge](../judge/SKILL.md).** For the initial design explicitly invoke only the rubric phase of `/judge` before implementation results are visible. Record common scenarios, fixed weights and any justified dynamic categories. On redesign, carry the frozen rubric forward and add the new regression checks. The main agent creates a fresh private `.agents/artifacts/judgment/<slug>/<run-id>/` in the originating checkout and saves the returned rubric as `rubric.yaml` there. Do not score or integrate yet.
3. **Build — [implement](../implement/SKILL.md).** Invoke `/implement` in feature mode for both designs. Dispatch one worker per worktree in parallel. Collect source changes, build results, unit tests and blockers. Wait for all workers. Begin app verification only after selection and minmax.
4. **Select — [judge](../judge/SKILL.md).** Resume `/judge` with the frozen rubric. Compare source, design fidelity, builds and unit tests. The main agent saves the decision and evidence references in `judgment.yaml` beside the rubric. Without a single eligible winner, preserve all worktrees and go to reporting.
5. **Refine — [minmax](../minmax/SKILL.md).** Call `/minmax` with the decision and spec. Capture transfer decisions and the post-minmax snapshot. If eligibility or ranking assumptions change, repeat selection under the same rubric and preserve the original verdict.
   - **Optional review before final app verification.** The main agent decides whether to run [/anti-comment](../anti-comment/SKILL.md) on the winner. Consider unexplained suppressions, stale comments or workaround-heavy changes. If invoked, review the detective’s deletions and follow its workflow triage rules before further fixes. Record the decision and outcomes in the judgment. Resume only on the updated snapshot.
6. **Verification — winner only.** Read the matching `.claude/skills/verify-<app-name>/SKILL.md` using the target project’s identity. Confirm the verifier matches the winning app before running it against the shared contract. If multiple apps match, ask which one to verify. If the verifier is missing, offer `/create-verify-skill`. Run the full contract once on this winner. Save the report, source hashes and evidence in a fresh run directory. Link each report to its spec revision and judgment. Never verify losing candidates.
   - **PASS:** Proceed directly to integration for this exact snapshot and contract.
   - **FAIL:** Preserve the failed revision, worktrees and evidence. Return to step 1 with the complete verification report, original requirements, failing criterion IDs, reproduction steps, expected and observed results, evidence paths and prior design decisions. Have `/architect` diagnose the cause and revise the design before further implementation. Repeat steps 2–6 on the revision. Never bypass design by sending a failure directly to a worker. If the same failure recurs with no new evidence or viable design change, stop and report the blocker.
   - **BLOCKED:** Resolve missing prerequisites or harness problems and retry the affected verification. If still blocked, retain the worktrees and report the gap. Never infer a product defect from missing evidence.
7. **Automatic integration — main agent.** Proceed automatically only with a fresh final PASS for the exact winner and contract. Invalidate stale results and repeat affected checks before merging.
   - Wait for workers to stop. Check the recorded winning branch, canonical worktree, base ancestry and verified source hashes. Confirm the originating checkout is on the spec's exact `integration_branch` under `feature/` or `bugfix/`, distinct from the source and candidates. Never guess a missing target or merge into main.
   - Stage only reviewed winner paths including new source and tests. Inspect the staged diff and commit task changes if needed. Preserve unrelated edits and pre-existing staged changes. Stop if ownership is unclear. Exclude secrets, evidence and build outputs.
   - Check the commit matches the verified snapshot and descends from the integration tip. In the originating checkout run `git merge --ff-only <winner-sha>`. If already at that commit, skip the merge. On divergence or changed inputs, stop with worktrees intact. Never reset, force or push.
   - Confirm the integrated HEAD, rerun the winning build and unit tests, and record the branch, commit and results. If integration or tests fail, preserve all worktrees and go to reporting.
8. **Cleanup — main agent.** Include all recorded design revisions in cleanup. Archive each implementation, anti-comment and verification run from the candidate’s `.agents/artifacts/` into the originating project under the same relative path. Preserve internal paths and use a fresh run ID on collision. Validate copies and update links before removing only the archived, workflow-owned copies from candidates. Never delete unrelated artifacts. Inspect tracked, untracked and ignored files. Preserve reviewed losing work on its candidate branch by committing only explicit task paths after reviewing the staged diff. Exclude secrets and build outputs. Preserve existing staged work and user edits. Keep any worktree with uncertain ownership or unsaved valuable files. Check each recorded path and branch still match and retain HEAD. Automatically run `git worktree remove <path>` only for clean, preserved candidates. Never force removal. Retain candidate branches and check `git worktree list --porcelain`.
9. **Report — main agent.** Complete `judgment.yaml` and summarize the winner or blocker, comparative scores, eligibility, evidence, minmax decisions, verification, integration branch and commits, regression results, removed or retained paths with reasons and remaining risks. Link the spec, rubric, judgment, verification reports by revision and durable evidence. Mark skipped stages explicitly.
