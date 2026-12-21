# Feature Design: \[Feature Name\]

_Template v1. Works for human teams, AI coding agents, or a mix of both. Copy this doc for each new feature._

## 0. How to use this template

- **Humans:** Sections 1 to 8 carry the why and the what. Review those first.
- **Agents:** Read the whole doc before acting. Sections 6, 7 and 9 to 12 are your working contract.
- **Fill every section.** Write N/A with a reason instead of deleting a section.
- **Be testable.** If a requirement cannot be checked, rewrite it until it can.
- **Link, don’t paste.** Point to code, tickets and designs by path or URL.
- **Never guess silently.** Flag unknowns to a human instead of assuming.
- **Use RFC-style words:** MUST = required, SHOULD = strongly preferred, MAY = optional.

## 1. Metadata

| Field                     | Value                                                            |
| ------------------------- | ---------------------------------------------------------------- |
| Feature ID                | FEAT-000                                                         |
| Status                    | Draft / In review / Approved / In progress / Shipped / Abandoned |
| Accountable owner (human) | Name                                                             |
| Reviewers                 | Names                                                            |
| Implementers              | Humans and/or agents (name, model or tool)                       |
| Created / Last updated    | YYYY-MM-DD / YYYY-MM-DD                                          |
| Target release            | Version or date                                                  |
| Risk level                | Low / Medium / High                                              |
| Related links             | Ticket, PRD, design files, prior art, related features           |

## 2. Summary

_Three sentences maximum: what is being built, for whom, and why now._

&#91;Summary here\]

## 3. Problem and Motivation

- **Problem statement:** What is broken or missing today?
- **Who is affected:** Users, teams or systems, and roughly how many.
- **Evidence:** Data, support tickets, research, incidents, quotes (with links).
- **Cost of doing nothing:** What happens if we skip this?

## 4. Goals, Non-Goals and Success Metrics

**Goals** _(what this feature MUST achieve)_

- G1:
- G2:

**Non-goals** _(explicitly out of scope; this stops scope creep by people and agents)_

- N1:
- N2:

**Success metrics**

| Metric | Baseline | Target | How measured | Check date |
| ------ | -------- | ------ | ------------ | ---------- |
|        |          |        |              |            |

## 5. Users and Scenarios

**User stories**

- US1: As a \[role\], I want \[capability\], so that \[outcome\].
- US2:

**Key scenarios** _(include the happy path, edge cases and failure cases)_

| ID  | Scenario      | Expected behavior |
| --- | ------------- | ----------------- |
| SC1 | Happy path:   |                   |
| SC2 | Edge case:    |                   |
| SC3 | Failure case: |                   |

## 6. Requirements

### 6.1 Functional requirements

_Write acceptance criteria as Given / When / Then so a person or agent can verify them without asking._

| ID  | Requirement           | Priority | Acceptance criteria           |
| --- | --------------------- | -------- | ----------------------------- |
| FR1 | The system MUST ...   | Must     | Given ..., when ..., then ... |
| FR2 | The system SHOULD ... | Should   | Given ..., when ..., then ... |

_Weak: ‘Search should be fast.’ Strong: ‘Given 10,000 records, when a user searches, then results return in under 300 ms at p95.’_

### 6.2 Non-functional requirements

| Area                                   | Requirement |
| -------------------------------------- | ----------- |
| Performance                            |             |
| Security and privacy                   |             |
| Accessibility                          |             |
| Internationalization                   |             |
| Compatibility (browsers, OS, versions) |             |
| Reliability and error handling         |             |
| Observability (logs, metrics, alerts)  |             |

## 7. Constraints

The design MUST fit inside the constraints below. Do not propose replacing or reworking the existing architecture, stack or conventions to make a solution easier: a change that works today can create costly problems later.

**How to apply**

- Fixed constraints are non-negotiable. Do not suggest a design that breaks one, not even as an alternative.
- A Strong constraint changes only with explicit human approval.
- A Preference is followed unless there is a documented reason not to.
- If a constraint seems to block the best solution, design the best option that fits, then flag the conflict and its trade-offs to a human. Do not work around the constraint.
- Prefer the smallest change that reuses what already exists.

**Constraint register**

_The rows below are examples. Replace them with your project’s real constraints._

| ID  | Category               | Constraint                                                                  | Strictness | Why it exists                                                        | What this rules out                                                            |
| --- | ---------------------- | --------------------------------------------------------------------------- | ---------- | -------------------------------------------------------------------- | ------------------------------------------------------------------------------ |
| C1  | Data storage           | The project uses MySQL 8.0 as its only primary datastore.                   | Fixed      | Backups, tooling, existing data and team expertise all depend on it. | Switching database engines; adding Postgres, MongoDB or another primary store. |
| C2  | Language and framework | The backend uses \[language and framework, version\]. No new languages.     | Fixed      | Shared code, hiring and CI are built around it.                      | Rewrites, or new services in another language.                                 |
| C3  | Architecture           | \[Monolith or current service layout\]. New logic goes in existing modules. | Strong     | Keeps deployment and debugging simple.                               | New microservices, queues or event buses.                                      |
| C4  | Infrastructure         | The system runs on \[platform\]. No new managed services.                   | Strong     | Operating cost and on-call load.                                     | New cloud services or runtime platforms.                                       |
| C5  | Dependencies           | New third-party libraries need approval and an allowed license.             | Strong     | Security review, maintenance and licensing.                          | Adding packages freely.                                                        |
| C6  | Compatibility          | Public API v2 stays backward compatible.                                    | Fixed      | External clients depend on it.                                       | Breaking changes to existing endpoints or response shapes.                     |
| C7  | Conventions            | Follow existing patterns for errors, logging and testing (see Section 9).   | Preference | Consistency across the codebase.                                     | Introducing new patterns without a reason.                                     |

_Also consider: security and compliance rules, performance budgets, team skills and on-call capacity, budget, and deadlines._

## 8. Proposed Solution

### 8.1 Overview

_Describe the approach in plain language, then link to a diagram if there is one._

### 8.2 User-facing behavior

- Flow, screens and states (loading, empty, error, success)
- Copy and labels that must be exact
- Links to mockups

### 8.3 Technical design

- **Architecture and components touched:**
- **Data model and schema changes:**
- **APIs and interfaces** _(include request and response shapes, error codes)_:
- **Key algorithms or logic:**
- **New dependencies** _(name, version, license, reason)_:
- **Backward compatibility:**

### 8.4 Alternatives considered

| Option | Pros | Cons | Why not chosen |
| ------ | ---- | ---- | -------------- |
|        |      |      |                |

## 9. Context for Implementers

_This section lets an agent (or a new teammate) start without hunting for context._

**Read first**

| Path or link | Why it matters |
| ------------ | -------------- |
|              |                |

**Relevant code areas**

| Path | Role in this feature |
| ---- | -------------------- |
|      |                      |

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

- **In scope (may modify):**
- **Out of scope (do not modify):**

**Permission levels**

| Level                  | Actions                                                                       |
| ---------------------- | ----------------------------------------------------------------------------- |
| Allowed without asking | e.g. edit in-scope files, add tests, run local commands                       |
| Ask first              | e.g. add dependencies, change public APIs, alter schemas, touch shared config |
| Never                  | e.g. force-push, delete data, touch production, commit secrets, disable tests |

**Stop and ask a human when:**

- A requirement conflicts with another requirement, with existing behavior or with a constraint in Section 7.
- A question blocks the next task and this doc gives no answer or default.
- The change would exceed the in-scope paths or the time and size budget.
- Tests that were passing before cannot be made to pass without changing their intent.
- Anything irreversible or user-data-affecting is required.

## 11. Implementation Plan

_Break the work into small, independently verifiable tasks (about one pull request each). Every task needs a way to prove it is done._

| ID  | Task | Depends on | Files or area | Verification | Owner |
| --- | ---- | ---------- | ------------- | ------------ | ----- |
| T1  |      | None       |               |              |       |
| T2  |      | T1         |               |              |       |

**Milestones**

| Milestone | Tasks included | Target date |
| --------- | -------------- | ----------- |
| M1:       |                |             |

## 12. Verification and Definition of Done

### 12.1 Test plan

| Level                           | What is covered | How to run | Expected result |
| ------------------------------- | --------------- | ---------- | --------------- |
| Unit                            |                 |            |                 |
| Integration                     |                 |            |                 |
| End to end                      |                 |            |                 |
| Manual or exploratory           |                 |            |                 |
| Performance and security checks |                 |            |                 |

### 12.2 Definition of done

- [ ] All Must requirements pass their acceptance criteria
- [ ] Tests added or updated, and the full suite passes
- [ ] Lint, type checks and build pass
- [ ] No changes outside the in-scope areas (or approved in writing)
- [ ] Docs and changelog updated
- [ ] Observability in place (logs, metrics, alerts as specified)
- [ ] Rollout and rollback steps verified
- [ ] Reviewer sign-off recorded

### 12.3 Evidence to attach

_What the implementer must show: test output, screenshots, benchmark results, a summary of the diff, and a list of anything skipped or uncertain._

## 13. Rollout, Migration and Rollback

- **Feature flag:** name, default state, who can change it
- **Rollout phases:** e.g. internal, 5% of users, 50%, 100%, with exit criteria for each
- **Data migration:** steps, tooling, whether it is reversible
- **Rollback plan:** exact steps and how long they take
- **Monitoring during rollout:** dashboards, alerts, owner on call
- **Communication:** release notes, support briefing, user announcements

## 14. Risks, Assumptions and Dependencies

| Type       | Description | Likelihood | Impact | Mitigation or validation |
| ---------- | ----------- | ---------- | ------ | ------------------------ |
| Risk       |             |            |        |                          |
| Assumption |             |            |        |                          |
| Dependency |             |            |        |                          |

## Appendix: Author checklist

**Ready for human review**

- [ ] Summary, problem and goals are clear to someone outside the team
- [ ] Non-goals are explicit
- [ ] Success metrics have baselines and targets
- [ ] Alternatives and risks are documented

**Ready for an agent to implement**

- [ ] Every requirement has testable acceptance criteria
- [ ] Read-first files, commands and conventions are listed (Section 9)
- [ ] Constraints (Section 7), scope boundaries and stop-and-ask triggers are set (Section 10)
- [ ] Tasks are small, ordered and each has a verification step (Section 11)
- [ ] Definition of done and required evidence are unambiguous (Section 12)
