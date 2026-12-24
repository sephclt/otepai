---
name: feature-mode-lite
description: Implement a small feature, bugfix or project-driving harness in an existing repository when the user wants to handle runtime verification and shipping. Compare two designs and hand off the refined winner locally.
---

## Overview

Use this flow for a change the user can check manually or to build the tooling needed to drive an app. Finish with a recommended implementation in its own worktree, build and unit-test evidence, and instructions for trying it.

## Operating rules

- Pass `feature-mode-lite` to every stage and worker. Read the linked project skills. The main agent owns scoring and decisions. Only the architect creates skeletons. Assigned workers own implementation and test edits inside their worktrees. During optional review the detective may directly delete unnecessary comments. The main agent validates those edits and may directly apply trivial follow-up fixes.
- Limit execution to builds and relevant unit tests. Skip app verification, verifier generation, end-to-end driving and the regular Forge loop. Allow one unit-test-only Forge trial for a bounded anti-comment fix. When building a harness, exercise its logic with fixtures or test doubles and leave live operation to the user.
- Leave all changes uncommitted in place. Preserve user edits, candidate branches and worktrees. Do not stage, commit, merge, push, publish, deploy or clean up worktrees. The user controls shipping.

## Workflow

1. **Design — [architect](../architect/SKILL.md).** Trace the change, write `.agents/artifacts/design/<slug>/spec.yaml` and prepare the local feature or bugfix branch and two candidate skeletons. Keep the scope small. Distinguish unit cases from manual acceptance checks.
2. **Freeze — [judge](../judge/SKILL.md).** Explicitly invoke only the rubric phase before reviewing implementation results. Save `rubric.yaml` in a fresh private `.agents/artifacts/judgment/<slug>/<run-id>/` in the originating checkout.
3. **Build — [implement](../implement/SKILL.md).** Dispatch one worker per design in parallel. Collect changes, build results, unit-test evidence and blockers. Keep manual checks marked as deferred.
4. **Select — [judge](../judge/SKILL.md).** Explicitly resume judging with the frozen rubric. Save the decision in `judgment.yaml` beside the rubric. If no single winner qualifies, skip refinement and hand off the comparison with blockers.
5. **Refine — [minmax](../minmax/SKILL.md).** Evaluate transferable improvements once. Route accepted changes to the winning worker only. Rerun affected builds and unit tests and reassess material changes under the same rubric. Record the outcome in the judgment.
   - **Optional review before the final unit checks and manual handoff.** The main agent decides whether to run [$anti-comment](../anti-comment/SKILL.md) on the winner. Consider unexplained suppressions, stale comments or workaround-heavy changes. If invoked, review the detective’s deletions and follow its workflow triage rules before further fixes. Record the decision and outcomes in the judgment. Resume only on the updated snapshot. Rerun affected builds and unit tests before handoff.
6. **Hand off and stop.** Identify the winning branch and absolute worktree path, summarize changes and test results, link the spec and judgment, and list unresolved risks. Provide a short manual checklist with commands and expected outcomes. For a harness include prerequisites, a sample invocation, expected outputs and teardown. Clearly label unrun steps. Leave verification and shipping to the user.
