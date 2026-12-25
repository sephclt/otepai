---
name: no-prose
description: Audit unstructured agent-facing prose, replace enforceable rules with code, types, lints, and tests, and prune remaining text by blinded ablation. Use for /no-prose.
disable-model-invocation: true
---

When invoked directly, use this request: $ARGUMENTS

# No Prose

Reduce reliance on natural-language instructions by replacing them with mechanically enforceable constraints and empirically validating the necessity of remaining prose.

Prefer executable guarantees over instructions, evidence over intuition, and minimal context over exhaustive documentation.

Do not optimize for zero prose. Optimize for the minimum prose necessary to maintain agent effectiveness.

Execute the following four phases in order.

## 1. Identify

Discover and audit agent-facing prose within the target scope.

Inspect:

- Agent instruction files, including `AGENTS.md` and `CLAUDE.md`.
- System prompts and agent configurations.
- Skills, commands, and workflow definitions.
- Repository conventions and documentation consumed by agents.
- Natural-language constraints embedded in templates or source code.

Decompose prose into atomic directives. Separate actionable requirements from examples, explanations, and rationale.

Classify each directive:

| Classification        | Definition                                                        |
| --------------------- | ----------------------------------------------------------------- |
| Enforceable           | Can be expressed as a deterministic constraint.                   |
| Partially enforceable | Contains both mechanical and judgment-dependent requirements.     |
| Redundant             | Duplicates existing instructions or enforcement.                  |
| Contextual            | Communicates intent, rationale, domain knowledge, or preferences. |
| Obsolete              | No longer reflects the system or its requirements.                |

For each directive, record:

- Source and location.
- Intended behavior.
- Classification.
- Existing enforcement mechanisms.
- Candidate replacement.
- Consequences of omission or violation.

Inspect the actual implementation before concluding that a directive is enforced.

Establish a baseline of the original instructions, token count, existing checks, and representative agent tasks.

Do not modify prose during this phase.

## 2. Enforce

Replace mechanically enforceable directives with executable constraints.

Prefer the earliest and strongest practical enforcement mechanism:

1. **Code and architecture:** Make invalid operations impossible through interfaces, abstractions, and system design.
2. **Types and schemas:** Make invalid states unrepresentable or reject them at system boundaries.
3. **Lints and static analysis:** Detect invalid patterns before execution.
4. **Tests:** Verify required behavior, invariants, and regression prevention.
5. **Runtime checks:** Reject violations that cannot be detected earlier.
6. **Automation:** Ensure checks run at appropriate workflow boundaries, including CI.

Reuse existing mechanisms before introducing new ones.

For each replacement:

- Preserve the semantic intent of the original directive.
- Prefer simple, deterministic mechanisms.
- Provide actionable diagnostics when violations occur.
- Verify that compliant behavior passes.
- Verify that representative violations fail.
- Confirm that enforcement runs in the relevant execution path.

A check that exists but is not executed does not constitute enforcement.

For partially enforceable directives, extract and enforce the mechanical portion. Retain the judgment-dependent portion as a candidate for evaluation.

Do not introduce unnecessary dependencies, brittle checks, architectural complexity, or disproportionate maintenance costs merely to eliminate prose.

Remove or shorten superseded prose only after verifying that its replacement works and that any remaining information is preserved.

Treat navigation and discoverability separately from enforcement. An enforced rule may still benefit from a concise explanation when agents cannot readily discover the mechanism or understand its diagnostics.

## 3. Evaluate

Evaluate whether remaining prose contributes measurable value through blinded ablation.

### Establish the control

Use the enforced system with all remaining prose intact as the control condition.

Keep code, tools, permissions, model configuration, task inputs, and evaluation criteria consistent across experimental conditions.

### Construct the task suite

Select representative tasks that exercise the behaviors addressed by the audited directives.

Include:

- Routine tasks.
- Edge cases.
- Tasks requiring architectural or domain knowledge.
- Tasks likely to expose omitted instructions.
- Previously observed failure modes.

Define success criteria and acceptable degradation thresholds before running experiments.

### Perform blinded ablation

For each candidate directive or coherent group of directives:

1. Create a treatment condition with the candidate prose removed.
2. Run equivalent tasks under control and treatment conditions.
3. Use fresh, independent agent contexts.
4. Repeat trials where stochastic behavior may affect results.
5. Randomize and anonymize outputs before evaluation.
6. Evaluate outputs without revealing their experimental condition.
7. Compare outcomes against the predefined acceptance criteria.

Neither executing agents nor evaluators should be explicitly informed of the ablation hypothesis. Evaluators must not receive the instruction variants or condition labels.

Prefer deterministic evaluation wherever possible. Use blinded human or model-based judgment for qualitative properties that cannot be evaluated mechanically.

Measure relevant outcomes:

- Task completion.
- Functional correctness.
- Constraint violations.
- Regression frequency.
- Architectural consistency.
- Unnecessary changes.
- Tool calls and retries.
- Token consumption.
- Execution time.
- Output quality.

### Decide

Assign each candidate one disposition:

- **Remove:** Evidence supports removal within the predefined acceptance thresholds.
- **Compress:** The information remains useful but can be expressed more concisely.
- **Retain:** Removal causes unacceptable degradation.
- **Inconclusive:** Evidence is insufficient to justify removal.

Do not interpret an absence of observed failures as proof of equivalence.

Retain inconclusive directives unless their removal is independently justified.

Evaluate the combined reduced instruction set after individual ablations to detect interactions between directives.

If degradation is observed, restore the smallest necessary subset and reevaluate.

### Handle limitations

If independent agent executions, repeated trials, or blinded evaluation are unavailable, explicitly report the limitation.

Do not fabricate experimental results or describe subjective inspection as blinded ablation.

Preserve unvalidated prose unless another verified basis for removal exists.

## 4. Report

Produce an auditable record of the changes, enforcement coverage, experimental evidence, and remaining prose.

### Summary

Report:

- Original and final prose size.
- Absolute and percentage token reduction.
- Number of directives identified.
- Number of directives mechanically enforced.
- Number of directives removed, compressed, retained, or inconclusive.
- Baseline and final evaluation outcomes.

Distinguish measured token counts from estimates.

### Directive ledger

For every audited directive, record:

| Source | Directive | Classification | Replacement | Evidence | Disposition |
| ------ | --------- | -------------- | ----------- | -------- | ----------- |

Reference concrete file paths, symbols, checks, tests, or experimental results.

### Enforcement changes

Describe:

- Added or modified enforcement mechanisms.
- Violations they prevent or detect.
- Verification results.
- Where and when checks execute.
- Any remaining enforcement gaps.

### Ablation results

Report:

- Task suite and evaluation methodology.
- Control and treatment configurations.
- Trial counts.
- Acceptance thresholds.
- Observed outcomes.
- Uncertainty and limitations.
- Decisions supported by the evidence.

### Remaining prose

For each retained directive, explain why it cannot yet be safely removed.

Distinguish essential context from unresolved enforcement opportunities and inconclusive experimental results.

### Final verification

Confirm that:

- Existing checks and tests pass.
- New enforcement mechanisms reject representative violations.
- Retained prose accurately reflects the implementation.
- Removed directives have a documented justification.
- Combined evaluation meets the predefined acceptance criteria, or deviations are explicitly disclosed.
- All changes are reviewable and reversible.

# Operating Principles

- Prefer prevention over detection.
- Prefer detection over instruction.
- Prefer deterministic checks over probabilistic compliance.
- Prefer demonstrated necessity over assumed usefulness.
- Prefer concise context over repetitive guidance.
- Never remove a requirement merely because it is difficult to enforce.
- Never confuse fewer tokens with better agent performance.
- Never claim enforcement without verification.
- Never claim experimental evidence without experiments.
- Preserve human-facing documentation unless explicitly included in scope.
- Preserve security, authorization, and safety boundaries throughout the process.

A successful run leaves the system more enforceable, the instructions more concise, and the agent no less effective within the limits of the available evidence.
