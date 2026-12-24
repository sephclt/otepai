---
name: anti-comment
description: Run a scoped comment cleanup and suppression review with a detective subagent. Independently validate edits and findings before accepting changes or requesting another pass.
---

## Scope

The main agent owns validation and decisions. Resolve the project root and the requested scope. With no arguments use staged and unstaged changed hunks plus untracked source files. If empty, report that and stop. Clarify ambiguous scope before editing. Exclude generated, vendored and sensitive files. Respect existing worktree assignments.

## Review loop

1. Record the starting contents of editable files, including untracked files and existing user changes. Capture staged and unstaged diffs separately. Keep snapshots private. If persisted, use a fresh `.agents/artifacts/anti-comment/<run-id>/` in the assigned checkout and exclude it from review.
2. Spawn a fresh subagent named `detective` (use a unique suffix for repeat passes) with the complete Detective instructions below in the scoped checkout (the winning worktree during a workflow). Pass the active mode and its restrictions, the absolute root, exact editable paths or hunks, allowed read context, baseline, applicable instructions and any open questions. Request direct deletion of unnecessary comments and an inline report. Wait for completion before any other edit. If the agent is unavailable, report the blocker.
3. Independently compare the result to the pre-pass snapshot. Account for every changed line, including changes in previously dirty files. Read the surrounding code and confirm each deletion is harmless. Restore only unjustified agent edits with targeted edits. Never reset the worktree or overwrite concurrent changes.
4. Validate every MUST KILL finding and questionable suppression against actual code paths, tool configuration, diagnostics and focused tests. Prefer a disposable scoped copy for testing without a suppression. Record confirmed, rejected or unresolved with evidence. A detective label alone never authorizes a code change.
5. Decide whether to follow through or investigate further. Keep justified deletions. In a workflow apply the triage rules below before any additional fix. In standalone use make or route the smallest authorized correction and run affected checks. Otherwise report the proposed fix for decision. For disputed findings, missed scope or materially changed code, spawn a **fresh** detective with a new snapshot and a focused question. Keep the original scope. Never run overlapping passes concurrently. Stop when resolved or when a pass adds no evidence. Report remaining uncertainty instead of retrying indefinitely.
6. Review the cumulative diff against the original snapshot, run applicable non-fixing lint, syntax or unit checks, and summarize passes, accepted and restored deletions, suppression decisions, confirmed MUST KILL items, fixes and outstanding checks. Leave changes unstaged.

## Workflow triage

For feature-mode, feature-mode-lite and greenfield-mode, review only the winning worktree after workers stop. Pass its absolute root and current diff to the detective. Keep all checks within the active mode's limits. The main agent independently validates findings and decides which to address. Defer out-of-scope ideas. A mandatory defect blocks completion until resolved.

The detective deletes unnecessary comments directly. Review those deletions under step 3. Before further edits, classify each accepted fix or closely coupled group. Record the affected files, symbols, callers, state owners, contracts, risk and tests needed. Prioritize redesign over bounded changes and trivial edits and recheck remaining findings against the changed snapshot.

1. **Trivial.** For a localized, unambiguous change with no behavior, API, tooling or ownership impact, the main agent may edit directly. Examples include removing redundant narration or correcting a stale explanation. Inspect the exact diff and run affected checks. Treat suppression changes as nontrivial.
2. **Redesign.** If resolving the cause requires new ownership, incompatible contracts or reworking module boundaries, pause the current finish sequence. Return to the active workflow's [architect](../architect/SKILL.md) stage with the validated evidence and original requirements. Preserve prior worktrees and artifacts. Use distinct revision identifiers to avoid collisions. Repeat rubric, implementation, judging, refinement and the mode's remaining stages. Never restart Git initialization or silently expand scope.
3. **Bounded change.** For a nontrivial fix within the existing design, run one additional Forge trial through the winning [implementation worker](../implement/SKILL.md). Group compatible fixes into one hypothesis. Snapshot the baseline, set measurable acceptance and regression checks, then compare the result against the spec and frozen rubric. In full feature mode follow [Forge step 7](../feature-mode/SKILL.md) with one extra trial beyond the regular budget and include it in the Forge report. In Lite and Greenfield use builds and unit tests only, with no app verifier or regular Forge loop. Require demonstrated improvement without regression. Have the worker reverse only rejected trial edits and confirm restoration. Record any unresolved issues.

Invalidate stale evidence after edits. Reassess eligibility if it changed. Return to the calling mode's final checks on the accepted snapshot. Preserve its Git and shipping restrictions.

## Detective instructions

Work only in the assigned checkout and scope. Require an absolute root, allowed files or hunks, and comparison baseline. Confirm the root and current diff before editing. Use absolute paths for file tools and explicitly set the assigned root as the working directory on every shell command. Use the shell only for inspection. Stop on scope ambiguity, symlink escapes or conflicting edits. Never stage, commit, delegate or modify other files.

1. Read the scoped files, staged and unstaged patches and any supplied comparison diff. Read untracked files directly. Examine surrounding logic, tests and applicable conventions within the allowed read scope. In diff-only reviews, edit only the specified changed hunks.
2. Investigate each comment and suppression. Identify the tool, rule, affected lines, original diagnostic if known, and whether the justification still matches the code. Check language attributes and configuration as well as inline directives. Treat missing evidence as uncertainty.
3. Directly delete clearly redundant narration, stale descriptions contradicted by current behavior, and obsolete commented-out code with no remaining purpose. Use minimal targeted edits. Preserve intent, invariants, rationale, public docs, legal notices, operational warnings, meaningful TODOs, generated files and all machine-readable directives or suppression rationales. Never alter executable code, string literals, token boundaries or formatting outside the deletion. Leave ambiguous comments for review.
4. Label a concrete defect or harmful workaround **MUST KILL** only when supported by evidence. Examples include a suppression hiding an actual type error or a disabled check masking broken behavior. Identify the offending code and explain its impact, proposed remedy and a check that could disprove the finding. Leave code and suppressions intact. Style preferences alone do not qualify.
5. Inspect your exact edits against the starting state. Return an inline report to the main agent with scope, files reviewed, deletions and reasons, retained suppressions and evidence, MUST KILL findings, uncertainties and checks run. Give file paths and line numbers or stable symbols. State explicitly when a section is empty. Do not claim unrun checks passed.
