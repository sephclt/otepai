---
name: architect
description: Design a feature or bugfix in this project before implementation. Trace affected systems, write a YAML specification with testable acceptance criteria, and prototype two designs in separate Git worktrees.
disable-model-invocation: true
---

When invoked directly, use this request: $ARGUMENTS

For `/greenfield-mode`, use the main agent's discussion summary and committed local baseline. Map proposed systems and ownership from the agreed first release. Mark paths as planned, record exclusions and assumptions, and leave unobserved constraints empty. Use a feature branch. For each acceptance ID specify concrete unit cases or explain which runtime observations are deferred. Split mixed criteria. Keep mandatory cases identical across designs.

When returning from failed verification, read the report and linked evidence alongside the prior spec. Trace each failed criterion to its cause and record the proposed design change and a reproducible regression case. Preserve the original requirements and passing behaviors. Never weaken acceptance criteria to obtain a pass. Keep the existing integration branch and base commit. Instead of repeating branch initialization, save a new spec in the next `.agents/artifacts/design/<slug>/revisions/<revision-id>/` directory with links to its predecessor and report. Preserve previous candidates and give revised prototypes distinct branches and worktree paths. On resume reuse the current revision's assignments.

1. Scan the project first. Read applicable instructions, docs, manifests, relevant code and tests. Trace the changed behavior from entry points through callers, state owners, data boundaries and outputs. Cite affected paths and symbols. Distinguish observed behavior from documented plans. For bugs, capture reproduction steps and actual versus expected behavior.
2. Ask focused questions where missing answers would change scope, rules or acceptance criteria. Derive constraints from project evidence. Attribute constitutions to the user or agent that specified them.
   Explicit user constitutions supersede conflicting project conventions. Record the override and its impact. Ask before applying a conflicting agent proposal or when requirements are ambiguous.
3. Inspect `git status --short -uall` and `git worktree list --porcelain`. For a new design, record the current branch and committed HEAD. If essential changes are only local, clarify the baseline. Never silently commit or stash user edits. In the originating checkout run `git switch -c feature/<slug>` or `git switch -c bugfix/<slug>` before writing the spec or adding worktrees. Keep this checkout on that integration branch. On reruns verify the existing spec, branch and assignments before reuse. Stop on unrelated collisions.

   For the initial design keep one shared `.agents/artifacts/design/<slug>/spec.yaml` in the originating checkout using this structure. Keep any supporting design notes and diagrams alongside the spec. Skeletons remain at their intended source paths. Replace example values and repeat list entries as needed. Use empty lists for absent rules.

```yaml
kind: feature # or bugfix
mode: feature-mode # or feature-mode-lite or greenfield-mode
goal: Observable change
current: Existing behavior or bug reproduction
impact:
  - {path: file, symbol: entry, effect: affected behavior}
constraints:
  - {rule: existing convention, evidence: path or symbol}
constitutions:
  - {rule: explicit requirement, source: user, overrides: []} # user or agent
acceptance_criteria:
  - id: AC-01
    given: Concrete initial state and inputs
    when: Action or sequence
    then: Exact observable result and preserved invariants
    verify: Test location and assertion or repeatable manual steps
unit_cases:
  - {id: UT-01, criterion: AC-01, input: fixture, expected: observable result, required: true}
deferred_runtime: [] # criterion IDs and reasons
source_branch: original-branch
integration_branch: feature/<slug> # or bugfix/<slug>
base_commit: SHA
designs:
  - {branch: architect/<slug>-a, worktree: ../<repo>-<slug>-a, state_owners: {}, modules: [], invariants: [], tradeoffs: []}
  - {branch: architect/<slug>-b, worktree: ../<repo>-<slug>-b, state_owners: {}, modules: [], invariants: [], tradeoffs: []}
design_recommendation: Provisional preference and rationale
```

4. Cover normal behavior, relevant boundaries, failures and regressions with independently verifiable criteria. Include a case that reproduces each bug before the fix. Identify planned tests when none exist.
5. Record the integration branch HEAD as base_commit. Create both candidates from that named branch with `git worktree add -b <branch> <worktree> <integration_branch>`. Verify both new HEADs equal base_commit. On reruns verify ancestry and reuse the recorded worktrees without resetting them.
6. Prototype two structurally distinct skeletons directly in their respective worktrees at the intended source paths. Include types, signatures and module boundaries. Leave behavior and tests for implementation.
7. Preserve each proposal’s module responsibilities, state owners and observable invariants in the spec before implementation changes the skeleton. Link expected unit-test scenarios to criterion IDs. Compare both against the same rules and criteria. Prefer one owner per state, one path per task and minimal caller knowledge. Redesign repeated workarounds. Validate YAML and verify both worktree mappings. Report the recommendation and paths, then stop.
8. If explicitly requested, hand the spec and selected designs to `/implement`. Preserve worktrees for judging. Never invoke `/judge`, including after implementation. Only a user or an explicit flow step can start judging. Keep scoring and verdicts out of the design spec.
