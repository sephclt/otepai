---
name: anti-comment
description: Run a scoped comment cleanup and suppression review with a detective subagent. Independently validate edits and findings before accepting changes or requesting another pass.
argument-hint: "[files, directory, or Git diff range]"
disable-model-invocation: true
---

## Scope

Requested scope: $ARGUMENTS

The main Claude Code session owns validation and decisions. Resolve the project root and the requested scope. With no arguments use staged and unstaged changed hunks plus untracked source files. If empty, report that and stop. Clarify ambiguous scope before editing. Exclude generated, vendored and sensitive files. Respect existing worktree assignments.

## Review loop

1. Record the starting contents of editable files, including untracked files and existing user changes. Capture staged and unstaged diffs separately. Keep snapshots private. If persisted, use a fresh `.agents/artifacts/anti-comment/<run-id>/` in the assigned checkout and exclude it from review.
2. Use Claude Code's Agent tool to start a fresh `detective` subagent in the scoped checkout (the winning worktree during a workflow). Keep `subagent_type` set to `detective` and give repeat passes unique names. Supply the active mode and its restrictions, the absolute root, exact editable paths or hunks, allowed read context, baseline, applicable instructions and any open questions. Request direct deletion of unnecessary comments and an inline report. Wait for completion before any other edit. If the agent is unavailable, report the blocker.
3. Independently compare the result to the pre-pass snapshot. Account for every changed line, including changes in previously dirty files. Read the surrounding code and confirm each deletion is harmless. Restore only unjustified agent edits with targeted edits. Never reset the worktree or overwrite concurrent changes.
4. Validate every MUST KILL finding and questionable suppression against actual code paths, tool configuration, diagnostics and focused tests. Prefer a disposable scoped copy for testing without a suppression. Record confirmed, rejected or unresolved with evidence. A detective label alone never authorizes a code change.
5. Decide whether to follow through or investigate further. Keep justified deletions. In a workflow apply the triage rules below before any additional fix. In standalone use make or route the smallest authorized correction and run affected checks. Otherwise report the proposed fix for decision. For disputed findings, missed scope or materially changed code, spawn a **fresh** detective with a new snapshot and a focused question. Keep the original scope. Never run overlapping passes concurrently. Stop when resolved or when a pass adds no evidence. Report remaining uncertainty instead of retrying indefinitely.
6. Review the cumulative diff against the original snapshot, run applicable non-fixing lint, syntax or unit checks, and summarize passes, accepted and restored deletions, suppression decisions, confirmed MUST KILL items, fixes and outstanding checks. Leave changes unstaged.

## Workflow triage

For feature-mode, feature-mode-lite and greenfield-mode, review only the winning worktree after workers stop. Pass its absolute root and current diff to the detective. Keep all checks within the active mode's limits. The main agent independently validates findings and decides which to address. Defer out-of-scope ideas. A mandatory defect blocks completion until resolved.

The detective deletes unnecessary comments directly. Review those deletions under step 3. Before further edits, classify each accepted fix or closely coupled group. Record the affected files, symbols, callers, state owners, contracts, risk and tests needed. Prioritize redesign over bounded changes and trivial edits and recheck remaining findings against the changed snapshot.

1. **Trivial.** For a localized, unambiguous change with no behavior, API, tooling or ownership impact, the main agent may edit directly. Examples include removing redundant narration or correcting a stale explanation. Inspect the exact diff and run affected checks. Treat suppression changes as nontrivial.
2. **Redesign.** If resolving the cause requires new ownership, incompatible contracts or reworking module boundaries, pause the current finish sequence. Return to the active workflow's [architect](../architect/SKILL.md) stage with the validated evidence and original requirements. Preserve prior worktrees and artifacts. Use distinct revision identifiers to avoid collisions. Repeat rubric, implementation, judging, refinement and the mode's remaining stages. Never restart Git initialization or silently expand scope.
3. **Bounded change.** For a confirmed nontrivial issue within the design, send the evidence and intended behavior to the winning [implementation worker](../implement/SKILL.md). Request the smallest correction and a targeted regression test. Review the diff and build and unit-test results before resuming the active workflow. When app verification fails, follow the workflow's return to design instead of applying this route.

Invalidate stale evidence after edits. Reassess eligibility if it changed. Return to the calling mode's final checks on the accepted snapshot. Preserve its Git and shipping restrictions.
