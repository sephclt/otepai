# Bugfix Design: \[Bugfix Name\]

_Template v1. Mirrors FEATURE-DESIGN.md's section numbering (§5 scenarios, §6.1 acceptance criteria, §7 constraints, §9 implementer context, §10 scope) so downstream agents can rely on them. Copy this doc for each new bugfix._

## 0. How to use this template

- **The motivation comes from the project, not from a person.** A feature follows what the user wants; a bugfix follows what the project needs. Design the fix the evidence and the broken feature's own design demand — within the constraints — not what someone instructed.
- **Evidence first.** The orchestrator passes logs, error codes, repro output, verification findings. Record them in §3 before proposing anything.
- **A bugfix restores intended behavior, it does not redefine it.** A bug means the product violates its own design. If the product *matches* the design but the design does not match what the user requested, that is a request change (a disconnect between the request and the interpretation), not a bug — stop and flag it for a human decision instead of filling in this template. Same if the original design itself is wrong (a design-level change). See the triage in §3.
- **Fill every section.** Write N/A with a reason instead of deleting a section.
- **Be testable.** The repro MUST be a failing test before the fix and a passing test after.
- **Link, don't paste.** Point to the broken feature's design doc by path; quote only the key lines of a log.
- **Never guess silently.** Flag unknowns to a human instead of assuming.
- **Use RFC-style words:** MUST = required, SHOULD = strongly preferred, MAY = optional.

## 1. Metadata

| Field                     | Value                                                            |
| ------------------------- | ---------------------------------------------------------------- |
| Bugfix ID                 | FIX-000                                                          |
| Broken feature/bugfix ID  | FEAT-000 (link to its FEATURE-DESIGN.md)                         |
| Status                    | Draft / In review / Approved / In progress / Shipped / Abandoned |
| Accountable owner (human) | Name                                                             |
| Reviewers                 | Names                                                            |
| Implementers              | Humans and/or agents (name, model or tool)                       |
| Created / Last updated    | YYYY-MM-DD / YYYY-MM-DD                                          |
| Target release            | Version or date                                                  |
| Severity                  | Low / Medium / High / Critical                                   |
| Evidence sources          | Logs, error codes, VERIFICATION.md, reports (links)              |

## 2. Summary

_Three sentences maximum: what is broken, how it shows, and what the fix restores._

&#91;Summary here\]

## 3. Problem, Evidence and Reproduction

_What the orchestrator passed and what it proves. Facts, not wishes — this is the motivation._

**Triage — bug or request change?** _(Fill in first. If the verdict is not "Bug", stop and flag it to the orchestrator for a human decision.)_

- The observed behavior violates the broken feature's own design (its acceptance criteria, scenarios) → **Bug**: something is wrong with the project itself. Proceed.
- The observed behavior matches the design, but the design does not match what the user requested → **Request change**: a disconnect between the request and the interpretation. Not a bug — it follows what the user wants and belongs to the feature path under a human decision.
- Verdict: &#91;Bug — proceed / Request change — flagged / Design flaw — flagged\]

- **Symptom:** What is observably wrong (user-facing and/or system-facing).
- **Affected behavior:** Which feature and which of its requirement/scenario IDs (FR1, SC2) are violated.

**Evidence register**

| ID | Type (log, error code, stack trace, verification finding, metric) | Source (path/link) | Key excerpt | What it proves |
| -- | ----------------------------------------------------------------- | ------------------ | ----------- | -------------- |
| E1 |                                                                   |                    |             |                |

**Reproduction**

| Step | Action | Expected (per the original design) | Observed |
| ---- | ------ | ---------------------------------- | -------- |
| R1   |        |                                    |          |

- **Reproducibility:** Deterministic / intermittent (conditions, frequency).

## 4. Root Cause and Fix Goals

**Root cause analysis**

- **Direct cause:** The defect in code/data/config, with file and line if known.
- **Why it happened:** How the defect escaped design, implementation and testing.
- **Blast radius:** What else the same defect can break.

**Fix goals** _(what the project needs so the feature works)_

- G1: Restore the behavior of FR#/SC# ...
- G2: Prevent the defect class from recurring silently (regression test) ...

**Non-goals** _(explicitly out of scope; a bugfix is not a refactor opportunity)_

- N1:
- N2:

## 5. Users and Scenarios

**Affected users**

- Who experiences the bug, how often, and how severely.

**Key scenarios** _(the failure and the regression cases, in Given/When/Then-friendly form)_

| ID  | Scenario                                                                    | Expected behavior                    |
| --- | --------------------------------------------------------------------------- | ------------------------------------ |
| SC1 | Failure case: the repro scenario — given ..., when ..., then it currently fails | MUST pass again after the fix        |
| SC2 | Regression case: existing behavior around the defect that MUST NOT change   | Stays passing                        |
| SC3 | Edge case adjacent to the defect                                            |                                      |

## 6. Requirements

### 6.1 Functional requirements

_Write acceptance criteria as Given / When / Then so a person or agent can verify them without asking. FR1 MUST be the repro: it fails before the fix and passes after._

| ID  | Requirement                              | Priority | Acceptance criteria                                        |
| --- | ---------------------------------------- | -------- | ---------------------------------------------------------- |
| FR1 | The system MUST again ... (the repro)    | Must     | Given ..., when ..., then ... (fails today, passes after)  |
| FR2 | The system MUST keep ... (regression guard) | Must  | Given ..., when ..., then ...                              |

### 6.2 Non-functional requirements

| Area                        | Requirement                                            |
| --------------------------- | ------------------------------------------------------ |
| Performance                 | The fix MUST not degrade ...                           |
| Security and privacy        |                                                        |
| Compatibility               |                                                        |
| Reliability and error handling |                                                     |
| Observability               | Enough logging/diagnostics to detect a recurrence      |

## 7. Constraints

The fix MUST fit inside the constraints below. Two sources apply: the existing architecture (or the constitutions, for a fresh project) **and the broken feature's own design** — its acceptance criteria are the definition of "working", and a bugfix MUST NOT rewrite them to make passing easier.

**How to apply**

- Fixed constraints are non-negotiable. Do not propose a fix that breaks one, not even as an alternative.
- A Strong constraint changes only with explicit human approval.
- A Preference is followed unless there is a documented reason not to.
- If the evidence shows the original design itself is wrong, or that the product matches the design but the design does not match what the user requested (a request change), it is no bugfix: flag it for a human decision instead of designing around it here.
- Prefer the smallest fix that addresses the root cause, not the symptom.

**Constraint register**

| ID | Category        | Constraint                                                                                     | Strictness | Why it exists                                    | What this rules out                                        |
| -- | --------------- | ---------------------------------------------------------------------------------------------- | ---------- | ------------------------------------------------ | ---------------------------------------------------------- |
| C1 | Original design | The acceptance criteria of FEAT-### (link its FEATURE-DESIGN.md) remain the definition of correct behavior. | Fixed | A bugfix restores intent; it does not redefine it. | Rewriting the broken feature's requirements or scenarios to match the buggy behavior. |
| C2 | ...             | _(carry over the project's architecture constraints / constitutions here)_                      |            |                                                  |                                                            |

## 8. Proposed Fix

### 8.1 Overview

_The fix in plain language: what changes, where, and why that addresses the root cause._

### 8.2 User-facing behavior change

- What users/systems observe differently after the fix (normally: the originally intended behavior).
- Copy and labels that must be exact, if the bug touched them.

### 8.3 Technical design

- **Root cause location:** files, modules, components.
- **The change:** code, schema, config; data repair if state was corrupted.
- **APIs and interfaces:** contract impact (a bugfix SHOULD NOT break contracts).
- **New dependencies** _(a bugfix SHOULD add none; justify any)_:
- **Backward compatibility:**

### 8.4 Alternatives considered

_Include "patch the symptom vs fix the root cause"._

| Option | Pros | Cons | Why not chosen |
| ------ | ---- | ---- | -------------- |
|        |      |      |                |

## 9. Context for Implementers

_This section lets an agent (or a new teammate) start without hunting for context._

**Read first**

| Path or link                          | Why it matters                             |
| ------------------------------------- | ------------------------------------------ |
| The broken feature's FEATURE-DESIGN.md | The definition of the intended behavior   |
|                                       |                                            |

**Relevant code areas**

| Path | Role in this fix |
| ---- | ---------------- |
|      |                  |

**Conventions to follow**

- Style guide and lint rules: \[link\]
- Existing code to imitate as a pattern: \[path\]
- Naming, error-handling and testing conventions:

**Glossary** _(domain terms an outsider would misread)_

| Term | Meaning |
| ---- | ------- |
|      |         |

**Environment and commands**

| Purpose             | Command |
| ------------------- | ------- |
| Setup               |         |
| Build               |         |
| Run locally         |         |
| Run unit tests      |         |
| Run full test suite |         |
| Lint and format     |         |

## 10. Scope Boundaries and Autonomy

**Files and areas**

- **In scope (may modify):** the smallest set that fixes the root cause, plus the regression test.
- **Out of scope (do not modify):** everything the fix does not need.

**Permission levels**

| Level                  | Actions                                                                        |
| ---------------------- | ------------------------------------------------------------------------------ |
| Allowed without asking | Edit in-scope files, add the regression test, run local commands               |
| Ask first              | Add dependencies, change public APIs, alter schemas, repair data               |
| Never                  | Redefine the original acceptance criteria, disable tests, force-push, touch production |

**Stop and ask a human when:**

- The evidence contradicts the original design (a design flaw, not a bug).
- The product matches the design but the design does not match what the user requested (a request change, not a bug).
- The fix would exceed the in-scope paths or break a constraint (§7).
- Tests that passed before cannot stay passing without changing their intent.
- Data repair is irreversible or affects user data.

## 11. Implementation Plan

_Small and ordered. T1 is always the failing regression test (from FR1)._

| ID | Task                                              | Depends on | Files or area | Verification        | Owner |
| -- | ------------------------------------------------- | ---------- | ------------- | ------------------- | ----- |
| T1 | Write the failing test that reproduces the bug (FR1) | None    |               | It fails before the fix |  |
| T2 | Implement the fix                                 | T1         |               | T1 passes           |       |
| T3 | Regression guard + full suite                     | T2         |               | Everything green    |       |

**Milestones**

| Milestone | Tasks included | Target date |
| --------- | -------------- | ----------- |
| M1:       |                |             |

## 12. Verification and Definition of Done

### 12.1 Test plan

| Level                 | What is covered                                  | How to run | Expected result          |
| --------------------- | ------------------------------------------------ | ---------- | ------------------------ |
| Unit                  | The repro (fails before → passes after) + guards |            |                          |
| Integration           |                                                  |            |                          |
| End to end            |                                                  |            |                          |
| Manual or exploratory |                                                  |            |                          |

### 12.2 Definition of done

- [ ] The repro test fails before the fix and passes after, with evidence attached
- [ ] All affected acceptance criteria of the broken feature pass again (§6.1)
- [ ] Regression scenarios (SC2...) stay passing; the full suite is green
- [ ] Lint, type checks and build pass
- [ ] No changes outside the in-scope areas (or approved in writing)
- [ ] Observability in place to detect a recurrence
- [ ] Rollback steps verified
- [ ] Reviewer sign-off recorded

### 12.3 Evidence to attach

_Before/after test output of the repro, the diff summary, data-repair records, and anything skipped or uncertain._

## 13. Rollout and Rollback

- **Data repair:** steps, tooling, reversibility — if the bug corrupted state.
- **Rollout:** how the fix ships (normally with the next release; hotfix criteria if Critical).
- **Rollback plan:** exact steps and how long they take.
- **Monitoring after rollout:** the signals that confirm the symptom is gone.

## 14. Risks, Assumptions and Dependencies

| Type       | Description | Likelihood | Impact | Mitigation or validation |
| ---------- | ----------- | ---------- | ------ | ------------------------ |
| Risk       |             |            |        |                          |
| Assumption |             |            |        |                          |
| Dependency |             |            |        |                          |

## Appendix: Author checklist

**Ready for human review**

- [ ] Triage (§3) concluded **Bug** — the behavior violates the design, not a request change
- [ ] The evidence register is filled with real sources — no speculation
- [ ] The repro is deterministic (or its conditions are documented)
- [ ] The root cause is identified, not just the symptom
- [ ] Non-goals make clear this is not a refactor

**Ready for an agent to implement**

- [ ] FR1 is the repro: fails before the fix, passes after
- [ ] Regression scenarios and guards are listed (SC2, FR2)
- [ ] Read-first files, commands and conventions are listed (§9)
- [ ] Constraints (§7), scope boundaries and stop-and-ask triggers are set (§10)
- [ ] Tasks are small, ordered and T1 is the failing repro test (§11)
- [ ] Definition of done and required evidence are unambiguous (§12)
