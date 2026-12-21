---
document_type: problem_definition
schema_version: "1.0"

id: "PDD-YYYY-NNN"
title: "[Problem Title]"

status: draft
priority: TBD

owner: TBD
author: TBD
created_at: YYYY-MM-DD
last_updated: YYYY-MM-DD

project: TBD
system: TBD

related_documents: []
related_issues: []
---

# 1. Executive Summary

## 1.1 Overview

[Describe the problem in a few concise paragraphs. Explain the situation, its impact, and why it deserves attention.]

## 1.2 Problem Statement

Use the following structure:

> [Affected user or system] cannot [achieve desired outcome] because [observed problem or barrier], resulting in [measurable or observable impact].

## 1.3 Why This Matters

[Explain the business, technical, operational, security, or user impact of the problem.]

---

# 2. Problem Context

## 2.1 Background

[Provide relevant historical, organizational, business, or technical context.]

## 2.2 Current State

[Describe how the affected process, system, or workflow currently operates.]

## 2.3 Expected State

[Describe the desired outcome without prescribing a technical implementation.]

## 2.4 Existing System

- System: TBD
- Relevant components: TBD
- Affected services: TBD
- External dependencies: TBD
- Existing integrations: TBD

[Describe how the affected functionality relates to the existing architecture.]

---

# 3. Stakeholders and Affected Users

Identify the people, teams, or systems that experience or influence the problem.

| ID      | Stakeholder | Role            | Interest / Impact |
| ------- | ----------- | --------------- | ----------------- |
| STK-001 | TBD         | Primary user    | TBD               |
| STK-002 | TBD         | System owner    | TBD               |
| STK-003 | TBD         | Supporting team | TBD               |

## 3.1 Primary Stakeholder

[Identify who experiences the problem most directly.]

## 3.2 Stakeholder Expectations

[Describe what each relevant stakeholder expects from the system.]

## 3.3 Stakeholder Conflicts

[Document conflicting expectations, priorities, or constraints, if any.]

---

# 4. Problem Analysis

## 4.1 Observed Symptoms

List the observable behaviors or conditions associated with the problem.

| ID      | Symptom | Context / Conditions | Evidence |
| ------- | ------- | -------------------- | -------- |
| SYM-001 | TBD     | TBD                  | EVD-001  |
| SYM-002 | TBD     | TBD                  | EVD-002  |

## 4.2 Root Cause Analysis

Distinguish confirmed causes from suspected causes.

| ID      | Potential Cause | Classification | Supporting Evidence |
| ------- | --------------- | -------------- | ------------------- |
| RCA-001 | TBD             | Hypothesis     | EVD-001             |
| RCA-002 | TBD             | Confirmed      | EVD-002             |

Classification: `confirmed`, `hypothesis`, `unverified`.

## 4.3 Impact Assessment

| Impact Area          | Description | Severity |
| -------------------- | ----------- | -------- |
| User Experience      | TBD         | TBD      |
| Performance          | TBD         | TBD      |
| Reliability          | TBD         | TBD      |
| Security             | TBD         | TBD      |
| Financial / Business | TBD         | TBD      |
| Maintainability      | TBD         | TBD      |
| Operations           | TBD         | TBD      |

Severity: `critical`, `high`, `medium`, `low`, `unknown`.

## 4.4 Frequency and Scope

- Frequency: TBD
- Affected users or systems: TBD
- Affected environments: TBD
- Reproducibility: TBD
- Known conditions: TBD

---

# 5. Evidence and Supporting Information

Document the information that supports the problem definition.

| ID      | Evidence Type | Description | Source | Confidence |
| ------- | ------------- | ----------- | ------ | ---------- |
| EVD-001 | User Report   | TBD         | TBD    | TBD        |
| EVD-002 | System Logs   | TBD         | TBD    | TBD        |
| EVD-003 | Metrics       | TBD         | TBD    | TBD        |

Evidence types may include:

- User interviews or reports
- Application logs and error traces
- Monitoring and performance metrics
- Database records and query analysis
- Existing source code
- System documentation
- Security assessments
- Reproduction steps
- Business reports

## 5.1 Evidence Limitations

[Document missing data, unreliable measurements, incomplete observations, or other limitations.]

---

# 6. Goals and Non-Goals

## 6.1 Goals

Describe the outcomes that solving this problem should achieve.

| ID       | Goal | Expected Outcome |
| -------- | ---- | ---------------- |
| GOAL-001 | TBD  | TBD              |
| GOAL-002 | TBD  | TBD              |

Goals must describe outcomes, not prescribe implementation choices.

## 6.2 Non-Goals

Explicitly document what this problem definition does not attempt to address.

| ID          | Non-Goal | Reason |
| ----------- | -------- | ------ |
| NONGOAL-001 | TBD      | TBD    |
| NONGOAL-002 | TBD      | TBD    |

---

# 7. Constraints and Dependencies

## 7.1 Technical Constraints

- Existing architecture: TBD
- Supported platforms: TBD
- Technology restrictions: TBD
- Performance requirements: TBD
- Compatibility requirements: TBD
- Infrastructure limitations: TBD

## 7.2 Security and Compliance Constraints

- Authentication requirements: TBD
- Authorization requirements: TBD
- Data protection requirements: TBD
- Audit and logging requirements: TBD
- Regulatory requirements: TBD

## 7.3 Business Constraints

- Budget: TBD
- Timeline: TBD
- Resource availability: TBD
- Organizational policies: TBD

## 7.4 Dependencies

| ID      | Dependency | Type                | Impact if Unavailable |
| ------- | ---------- | ------------------- | --------------------- |
| DEP-001 | TBD        | Internal / External | TBD                   |
| DEP-002 | TBD        | Internal / External | TBD                   |

---

# 8. Assumptions and Open Questions

## 8.1 Assumptions

Document statements currently treated as true but not yet verified.

| ID      | Assumption | Reason | Validation Method | Status      |
| ------- | ---------- | ------ | ----------------- | ----------- |
| ASM-001 | TBD        | TBD    | TBD               | Unvalidated |

## 8.2 Open Questions

Document information that must be clarified before proceeding.

| ID    | Question | Why It Matters | Owner | Status |
| ----- | -------- | -------------- | ----- | ------ |
| Q-001 | TBD      | TBD            | TBD   | Open   |
| Q-002 | TBD      | TBD            | TBD   | Open   |

## 8.3 Known Unknowns

[Document important areas where insufficient information is currently available.]

---

# 9. Success Criteria

Define how we will determine whether the problem has been adequately addressed.

Success criteria should be measurable or objectively verifiable whenever possible.

| ID     | Success Criterion | Measurement | Target |
| ------ | ----------------- | ----------- | ------ |
| SC-001 | TBD               | TBD         | TBD    |
| SC-002 | TBD               | TBD         | TBD    |

## 9.1 Validation Approach

[Describe how success will be evaluated, including tests, measurements, observations, and stakeholder feedback.]

## 9.2 Failure Conditions

[Describe conditions that would indicate the underlying problem remains unresolved.]

---

# 10. Risks of Inaction

Describe the potential consequences of leaving the problem unresolved.

| ID       | Risk | Likelihood | Impact | Mitigation / Consideration |
| -------- | ---- | ---------- | ------ | -------------------------- |
| RISK-001 | TBD  | TBD        | TBD    | TBD                        |
| RISK-002 | TBD  | TBD        | TBD    | TBD                        |

---

# 11. Solution Considerations

This section captures relevant considerations without committing to a solution.

## 11.1 Existing Solutions and Workarounds

[Document current workarounds, existing capabilities, or previous attempts to address the problem.]

## 11.2 Potential Approaches

[Optional. List possible solution directions, if already explored. Do not treat them as approved designs.]

| ID      | Approach | Potential Benefits | Potential Trade-offs | Status   |
| ------- | -------- | ------------------ | -------------------- | -------- |
| SOL-001 | TBD      | TBD                | TBD                  | Proposed |

## 11.3 Opportunity for Simplification

[Consider whether the problem could be eliminated or reduced through a simpler process, configuration change, or existing capability rather than new software.]

---

# 12. Problem Definition Review

## 12.1 Review Checklist

- [ ] The problem is clearly stated.
- [ ] The problem is distinguished from its proposed solution.
- [ ] Affected stakeholders are identified.
- [ ] Current system behavior is understood.
- [ ] Symptoms are documented.
- [ ] Root causes are distinguished from hypotheses.
- [ ] Supporting evidence is documented.
- [ ] Goals and non-goals are established.
- [ ] Constraints and dependencies are identified.
- [ ] Assumptions and open questions are documented.
- [ ] Success criteria are measurable or verifiable.
- [ ] Risks of inaction are understood.

## 12.2 Reviewers

| Reviewer | Role               | Decision | Date |
| -------- | ------------------ | -------- | ---- |
| TBD      | Engineering        | Pending  | TBD  |
| TBD      | Product / Business | Pending  | TBD  |

## 12.3 Review Decision

Status: `pending`, `approved`, `rejected`, `needs_revision`.

Decision Notes:

[Explain the review outcome and any required changes.]

---

# 13. Agent Handoff

## 13.1 Recommended Next Action

Select one:

- `clarification_required`
- `problem_definition_revision`
- `technical_design`
- `deferred`
- `rejected`

## 13.2 Agent Instructions

The next agent or engineering team must:

1. Read the entire document before proposing implementation details.
2. Preserve the distinction between confirmed facts, assumptions, hypotheses, and unresolved questions.
3. Never invent missing requirements, evidence, stakeholder decisions, or technical constraints.
4. Identify conflicts and inconsistencies before proceeding.
5. Avoid introducing technologies, services, or infrastructure without a documented engineering justification.
6. Treat proposed solutions as exploratory unless explicitly approved.
7. Refer to relevant evidence and identifiers when making claims.
8. Request clarification or document unresolved questions when essential information is missing.

## 13.3 Handoff Summary

[Summarize what the next stage must understand, investigate, or produce.]

---

# 14. Revision History

| Version | Date       | Author | Changes          |
| ------- | ---------- | ------ | ---------------- |
| 1.0     | YYYY-MM-DD | TBD    | Initial document |

---

# End of Problem Definition Document
