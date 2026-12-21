# Tasks: [Feature Name]

Design doc: [path or link] · Feature ID: FEAT-000

_Tracks the work and its status. Tasks implement the requirements in the design doc, so reference IDs (FR1, C1) rather than copying them._

## Rules

- Keep tasks small and independently verifiable (about one pull request each).
- Every task needs a verification step that proves it is done.
- The `orchestrator` owns this file: it updates **Status** as work starts and finishes and adds new tasks at the bottom. Other subagents must not edit it. Sole exception: the `architect` re-aligns the tasks when the design doc itself was updated (human-approved, logged in DECISIONS.md).
- Do not change a task's meaning without human approval. Record the change in DECISIONS.md.

**Status values:** Not started · In progress · Blocked · In review · Done

## Task table

| ID  | Task | Depends on | Files or area | Verification | Owner | Status      |
| --- | ---- | ---------- | ------------- | ------------ | ----- | ----------- |
| T1  |      | None       |               |              |       | Not started |
| T2  |      | T1         |               |              |       | Not started |

## Milestones

| Milestone | Tasks included | Target date |
| --------- | -------------- | ----------- |
| M1:       |                |             |
