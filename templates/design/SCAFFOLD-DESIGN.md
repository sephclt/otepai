# Scaffold Design: \[Project Name\]

*Template v1. For new projects and for large additions to existing projects. A short, whole-project overview that humans and agents read first. The detail for each feature lives in its own Feature Design doc.*

## 0. How to use this template

**When to use this template**

- **New projects.** This is the default.
- **Large additions to an existing project.** Use it when the work is too big for a Feature Design doc or introduces new components, such as a different programming language or a separate deployable. Example: building a frontend for an existing backend. Link the existing project under Connected project in Section 1, and list the interfaces you depend on (such as the backend’s API) in Shared Contracts (Section 10).
- Smaller changes to an existing project use a Feature Design doc instead.

**How to use it**

- **Humans** fill in Sections 1 to 7 (the inputs). The agent proposes Sections 8 to 10, and a human approves them.
- **Keep it short.** Aim for two to three pages. Link to detail instead of copying it.
- **Agents** read this doc for the big picture. When building a feature, work from that feature’s design doc and return here only for cross-cutting questions.
- **Do not guess.** Flag unknowns to a human instead of assuming.
- **Static reference.** Progress tracking does not belong in this doc.

**Agent workflow**

1. Read Sections 1 to 7.
2. Propose the architecture (Section 8) and split the project into features (Section 9).
3. Wait for human approval.
4. Create one Feature Design doc per feature and add its link to the Feature Map.

## 1. Metadata

| Field | Value |
| --- | --- |
| Project name and ID | PROJ-000 |
| Status | Draft / In review / Approved |
| Accountable owner (human) | Name |
| Created / Last updated | YYYY-MM-DD / YYYY-MM-DD |
| Repository | Link |
| Connected project | The existing project this extends, if any (link) |
| Related links | Brief, research, designs |

## 2. Vision and Problem

- **Summary** *(three sentences maximum: what it is, for whom, why)*:
- **Problem:** What is missing or broken today?
- **Target users:**
- **Why now:**

## 3. Goals, Non-Goals and Success Metrics

**Goals**

- G1:
- G2:

**Non-goals** *(explicitly out of scope)*

- N1:

**Success metrics**

| Metric | Target | How measured | Check date |
| --- | --- | --- | --- |
|  |  |  |  |

*Success metrics are checked by humans after release. They are not acceptance criteria. Acceptance criteria live in each Feature Design doc.*

## 4. Users and Key Journeys

| User | Needs |
| --- | --- |
|  |  |

**Key journeys** *(end-to-end, one line each; these help find feature boundaries)*

- J1:
- J2:

## 5. Scope

- **MVP** *(what must work for the first release)*:
- **Later** *(after the MVP)*:
- **Out of scope:**

## 6. Constitution

*Rules set by the user at the start of the project. The architecture MUST follow them. Do not propose breaking a Fixed rule. A Constitution describes what the user wants from the start, while constraints (used in Feature Design docs) describe an existing architecture. Once this project exists, its features and bug fixes inherit this Constitution as their constraints.*

**Strictness:** Fixed (never changes) · Strong (changes only with explicit human approval) · Preference (followed unless there is a documented reason)

*The rows below are examples. Replace them with your real rules.*

| ID | Category | Rule | Strictness | Why |
| --- | --- | --- | --- | --- |
| CT1 | Language and framework | Build the backend with \[language and framework, version\]. | Fixed | Team expertise. |
| CT2 | Data storage | Use MySQL 8.0 as the only primary datastore. | Fixed | Team expertise and operational familiarity. |
| CT3 | Hosting | Deploy on \[platform\]. No new managed services without approval. | Strong | Cost and on-call load. |
| CT4 | Budget and timeline | Deliver the MVP in \[N\] weeks with \[N\] developers. | Fixed | Funding. |
| CT5 | Compliance | Follow \[e.g. GDPR\]. Keep personal data inside the EU. | Fixed | Legal requirement. |

**Choices delegated to the agent** *(e.g. module layout, libraries, API style)*:

-

*Anything the Constitution does not cover and that is not listed above: propose it and wait for approval.*

## 7. Quality Priorities

*Rank what matters most. The ranking drives architecture trade-offs.*

| Rank | Quality | Target |
| --- | --- | --- |
| 1 | e.g. Simplicity |  |
| 2 | e.g. Time to market |  |
| 3 | e.g. Security |  |
| 4 | e.g. Performance |  |
| 5 | e.g. Scalability |  |

**Expected scale** *(users, data volume, traffic)*:

## 8. Architecture Overview

*Proposed by the agent, approved by a human.*

- **Style and why** *(e.g. modular monolith)*:
- **System context** *(users, external systems, integrations; link a diagram)*:

**Components**

| Component | Responsibility | Owns data | Tech |
| --- | --- | --- | --- |
|  |  |  |  |

**Key technical decisions**

| Decision | Choice | Alternatives considered | Why |
| --- | --- | --- | --- |
|  |  |  |  |

**Shared conventions** *(every feature MUST follow these)*

| Area | Convention |
| --- | --- |
| Repository structure |  |
| Code style and linting |  |
| API style |  |
| Error handling and logging |  |
| Authentication and authorization |  |
| Testing approach | Acceptance test-driven development: acceptance criteria are written first in each Feature Design doc. |
| CI/CD |  |
| Configuration and secrets |  |

## 9. Feature Map

*Proposed by the agent, approved by a human.*

**Rules**

- Each feature can be delivered and verified on its own, and gets its own Feature Design doc.
- Order by dependency. Foundations come first.
- Every feature serves at least one goal or journey.
- If a feature is too big for one design doc, split it.

**Phases:** 0 = Foundation · 1 = MVP · 2 = Later

| ID | Feature | Summary | Serves | Components | Depends on | Phase | Design doc |
| --- | --- | --- | --- | --- | --- | --- | --- |
| FEAT-001 | Project foundation | Repo, CI, configuration, base app skeleton | All | All | None | 0 | \[link\] |
| FEAT-002 |  |  |  |  | FEAT-001 | 1 | \[link\] |

## 10. Shared Contracts

*Where features touch each other. This lets an agent working on one feature avoid breaking another.*

| Shared item | Owned by | Used by | Defined in |
| --- | --- | --- | --- |
| e.g. User account model | FEAT-002 | FEAT-003, FEAT-005 | \[path or link\] |

## 11. Risks and Assumptions

| Type | Description | Impact | Mitigation or validation |
| --- | --- | --- | --- |
| Risk |  |  |  |
| Assumption |  |  |  |

## 12. Companion Documents and Changes

*This doc is static. Its working documents sit beside it and are separate from any feature’s documents.*

| Document | Purpose | Use |
| --- | --- | --- |
| DECISIONS.md | Architecture-level decisions made after approval | Primary |
| DISCUSSIONS.md | Open questions about the architecture | Primary |
| PROGRESSION.md | Log of scaffold-level work | Optional |
| HANDOFF.md | Current state for the next session | Optional |

**Not used:** TASKS.md and FEATURE.md. Feature work is planned and tracked in each Feature Design doc and its own documents, so agents building features have no route to change the architecture through this project’s files.

**Changing the architecture**

- Agents building a feature or fixing a bug MUST NOT change the architecture, the Constitution or this doc.
- If a feature needs an architecture change, flag it to a human instead of working around it.
- Architecture changes go through a new scaffold design or a scaffold design update, approved by a human and logged in DECISIONS.md.

## Appendix: Author checklist

**Ready for the agent to design the architecture**

- [ ] Vision, goals and non-goals are clear
- [ ] MVP scope is defined
- [ ] The Constitution is listed with strictness and reasons
- [ ] Quality priorities are ranked
- [ ] Choices delegated to the agent are listed

**Ready to hand off to feature design**

- [ ] Architecture and feature map are approved by a human
- [ ] Every feature has an ID, summary and dependencies
- [ ] Shared contracts and conventions are defined
- [ ] Every feature in the map links to its Feature Design doc
