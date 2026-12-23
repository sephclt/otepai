---
name: judge
description: Define a comparison rubric, evaluate implementation evidence, check eligibility and select a winner. Explicit user or flow invocation only.
disable-model-invocation: true
---

When invoked directly, use this request: $ARGUMENTS

# Judge implemented designs

Start only when the user invokes this skill or an explicit step in the active user-authorized flow calls it. Never start from a design recommendation, implementation completion or verification result alone.

The main agent owns the rubric, evidence review, scores and verdict. Never delegate these decisions. An implementation worker can return test results, never its own grade. The architect's provisional preference has no weight.

## Freeze the comparison

Read the supplied design directory or spec.yaml (default `.agents/artifacts/design/<slug>/spec.yaml`), proposed designs and user priorities. Match each candidate to its branch, canonical worktree and base commit. Distinguish intended responsibilities from observed code. Ask about material ambiguities. Never infer a missing proposal from its implementation.

Before inspecting results, return the following to the main agent as the frozen rubric. Reuse that rubric throughout the comparison.

- Contract IDs, binding constraints, approved deviations, target worktrees and shared baseline.
- Common change scenarios, trust boundaries, required unit-test behaviors, evidence sources and scoring anchors.
- Fixed categories below. Add a category only for a distinct decision that matters to these proposals, such as offline latency. State why, the common workload, measurement, direction, weight and anchors before scoring. Default to 10 weight units per added category. Apply every category to every candidate. Honor explicit user weights. Never tune weights after seeing results.

In greenfield mode use default weights of 35 for unit tests, 30 for correctness, 15 for extensibility, 10 for security and 10 for complexity in place of the table weights. Require a successful build and nonempty passing unit suite. Trace each mandatory case to a meaningful assertion against project behavior. Missing or skipped mandatory cases block eligibility. Review boundary coverage, isolation, reproducibility and whether incorrect results would fail the assertions. Score only the agreed unit-testable scope and design evidence. Record deferred runtime criteria separately without awarding points or blocking solely on their deferral.

## Collect comparable evidence

The caller stores the rubric, judgment and supporting evidence under `.agents/artifacts/judgment/<slug>/<run-id>/` in the originating checkout. Exclude `.agents/artifacts/` from product diffs, source hashes and complexity measures. Record branch, HEAD, dirty status and source hashes per candidate. Check the full change from base including staged, unstaged and untracked source. Separate product, test, generated and unrelated changes. Inspect actual call paths and ownership. Cite files and symbols for findings.

Run relevant unit tests in each assigned checkout using its native tools. Record commands, exits, passed, failed and skipped cases. Map assertions to the same required behaviors across designs. In feature-mode, feature-mode-lite and greenfield-mode, score from source, design fidelity, builds and unit tests only. Defer runtime acceptance to the final winner in feature mode, to the user in feature-mode-lite and beyond this workflow in greenfield mode. Do not require or use app verification reports for ranking. Outside these modes, use current matching verification reports and targeted checks as needed. A green suite alone cannot establish design fidelity. Do not edit candidates while judging.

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

## Return the decision

Return the frozen rubric, snapshot references, evidence, test results, dimension scores, eligibility, ranking, uncertainties and winner or blocker to the caller. Stop at selection. The caller owns subsequent stages and reporting.
