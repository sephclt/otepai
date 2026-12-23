---
name: judge
description: Compare implemented design candidates against a shared feature or bugfix spec, score the tradeoffs, select a winner and evaluate improvements from other candidates. Explicit user or flow invocation only. The main agent automatically merges the final winner into the recorded integration branch and cleans up candidate worktrees.
---

# Judge implemented designs

Start only when the user invokes this skill or an explicit step in the active user-authorized flow calls it. Never start from a design recommendation, implementation completion or verification result alone.

The main agent owns the rubric, evidence review, scores, verdict and minmax. Never delegate these decisions. An implementation worker can return test results, never its own grade. The architect's provisional preference has no weight.

## Freeze the comparison

Read the supplied design directory or spec.yaml, proposed designs and user priorities. Match each candidate to its branch, canonical worktree and base commit. Distinguish intended responsibilities from observed code. Ask about material ambiguities. Never infer a missing proposal from its implementation.

Before inspecting results, record the following in a new `judgments/<run-id>/rubric.yaml` beside the spec. Reuse that rubric throughout the comparison.

- Contract IDs, binding constraints, approved deviations, target worktrees and shared baseline.
- Common change scenarios, trust boundaries, required unit-test behaviors, evidence sources and scoring anchors.
- Fixed categories below. Add a category only for a distinct decision that matters to these proposals, such as offline latency. State why, the common workload, measurement, direction, weight and anchors before scoring. Default to 10 weight units per added category. Apply every category to every candidate. Honor explicit user weights. Never tune weights after seeing results.

## Collect comparable evidence

Record branch, HEAD, dirty status and source hashes per candidate. Check the full change from base including staged, unstaged and untracked source. Separate product, test, generated and unrelated changes. Inspect actual call paths and ownership. Cite files and symbols for findings.

Run relevant unit tests in each assigned checkout using its native tools. Record commands, exits, passed, failed and skipped cases. Map assertions to the same required behaviors across designs. Use current verification reports when they match the exact snapshot and contract. Obtain missing observations with targeted checks. A green suite alone cannot establish design fidelity. Do not edit candidates while judging.

## Score

Use raw 0–10 scores. Within each row score the three listed dimensions separately, then take their arithmetic mean. For benefits, 0 means absent or contradicted, 5 means partial with material gaps, 10 means fully supported for the defined scenarios. Interpolate with evidence. For complexity, 0 means minimal necessary work, 5 means moderate spread or indirection, 10 means pervasive or avoidable coupling.

| Category | Weight | Direction | Dimensions |
| --- | ---: | --- | --- |
| Correctness | 35 | higher | Acceptance behavior and regressions, fidelity to proposed owners and boundaries, appropriate implementation of contracts and failure handling |
| Extensibility | 20 | higher | Cost to add a feature, cost to remove one, stability of unrelated callers and interfaces |
| Security | 20 | higher | Exposure and privileges, controls across trust boundaries, containment and recovery on failure |
| Complexity | 15 | lower | Change size relative to scope, affected modules and downstream callers, avoidable branches or abstractions |
| Unit tests | 10 | higher | Required behaviors passing, edge and regression coverage, assertion quality and repeatability |

For extensibility, trace the same concrete addition and removal through each design. Count units that would change. For complexity, report files, line churn, affected symbols and a plausible simplification. Avoid comparing languages by line count alone. For security, reason from an adversary's access and goals using defensive threat modeling, documented controls and safe local negative tests. Explain which controls must hold, likely impact and residual uncertainty. Never equate lack of findings with proof of security. For tests, score behaviors rather than rewarding test count. Count a failed assertion as product evidence only when it demonstrates a real defect.

Convert each lower-is-better score to `10 - raw` once. Total out of 100 is `10 * sum(weight * adjusted) / sum(weight)`. Retain full precision until display. Missing evidence is BLOCKED, never zero or a pass. Do not publish comparable totals with missing dimensions. A confirmed mandatory requirement failure or unresolved critical security risk makes a candidate ineligible regardless of points. Report blockers before declaring a final winner. If none qualify, identify required fixes. Break exact ties by correctness, security, then lower complexity. Report any remaining tie.

## Minmax and verdict

For every other candidate, identify its strongest evidence-backed advantage over the leader. Consider transferring the idea even from an ineligible design. Record the source, affected winner modules, expected benefit, integration cost, security and complexity impact, regression checks and adopt/defer/reject rationale. Reject duplicate state or competing ways to perform the same task. If no advantage transfers, explain why. Without a winner, retain useful ideas for the next iteration.

Write `judgment.yaml` alongside the rubric with snapshot references, per-dimension scores and evidence, test results, eligibility, totals, ranking, verdict, uncertainties and minmax decisions. Report both paths. Keep projected improvements separate from measured scores. If refinement is requested, apply accepted ideas only in the winning worktree through the implementation workflow. Rerun affected checks and regression tests, then rescore with the frozen rubric and preserve both results.

## Automatically integrate the final winner

After minmax and any requested refinement, proceed without another confirmation for a single eligible final winner. A tie, unresolved comparison or no eligible winner leaves all worktrees intact.

1. Wait for all workers to stop. Verify the originating checkout is on the spec's exact `integration_branch` under `feature/` or `bugfix/`, distinct from source_branch and all candidates. Never merge into main or guess a missing destination. For legacy specs ask for the target if unknown. Recheck worktree identities, base ancestry and judged content hashes. Rejudge changed inputs before proceeding.
2. Preserve evidence referenced by the judgment outside disposable worktrees under the judgment directory. Update links. Inspect tracked, untracked and ignored files for work that must survive. On each candidate branch, commit only reviewed task changes, including new source and tests. Stage explicit paths and inspect the staged diff first. Skip empty commits. Preserve unrelated changes and pre-existing staged work. If ownership is unclear, leave that worktree intact and report it. Never include secrets or generated builds.
3. In the originating checkout verify the winner commit matches the judged source and descends from the integration tip. Run `git merge --ff-only <winner-sha>`. If already integrated, verify ancestry and resume cleanup. If histories diverge, preserve all worktrees and report the blocker. Never reset, force, push or merge the losing branches.
4. Verify the integrated commit and rerun the winning build and tests in the integration checkout. On failure retain the worktrees and report the failure. Otherwise automatically run `git worktree remove <path>` for each clean, recorded candidate after confirming its branch retains its HEAD and any valuable ignored files are preserved. Never force removal or touch unrelated worktrees. Keep candidate branches for recovery.
5. Check `git worktree list --porcelain`. Record integration branch, commit IDs, test results, archived evidence, removed paths and any retained paths with reasons in the judgment. Report incomplete cleanup explicitly.
