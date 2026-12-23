---
name: minmax
description: Refine a selected feature or bugfix winner using strengths from competing designs. Requires a judge decision.
disable-model-invocation: true
---

When invoked directly, use this request: $ARGUMENTS

## Refine after selection

The main agent starts with the spec, frozen rubric, candidate snapshots and one eligible winner from `/judge`. Stop on a tie, missing decision or changed candidate inputs. Preserve the original scores.

1. For each alternative, identify its strongest transferable advantage, even if the candidate was ineligible. Compare expected benefit, affected modules, integration cost, security, complexity and regression risks. Reject duplicate ownership or competing paths for the same task.
2. Return an adopt, defer or reject decision with evidence for each idea. If nothing improves the winner, keep it unchanged. Route approved refinements through `/implement` only in the winning worktree. Carry the active mode (feature-mode, feature-mode-lite or greenfield-mode) into refinements. Use its build and unit-test scope, including greenfield local-only Git and mandatory unit cases. In feature-mode-lite leave all shipping to the user. Otherwise leave commits and merges to the main agent.
3. Return decisions for the caller to include in `.agents/artifacts/judgment/<slug>/<run-id>/judgment.yaml`. Keep any supporting files in that run’s `minmax/` subdirectory. Return test evidence and the final source snapshot to the main agent. Stop after this handoff. If a refinement changes eligibility or ranking assumptions, return to the caller for reassessment under the frozen rubric.
