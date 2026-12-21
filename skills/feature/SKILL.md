---
name: feature
description: Design a feature for either an existing system or a fresh one. Use when the user wants something new built — delegates to the `architect` subagent and produces FEATURE-DESIGN.md plus the dynamic docs.
---

Delegate to the `architect` subagent (Opus) and pass the context below **in the prompt** — a subagent's context starts fresh, so it does not see this skill unless you include it.

Design a feature with constraints from the existing system or if its for fresh one, inherit the constitutions.

#### Feature Design

Be aware of the constraints. You are designing a feature for an already existing architecture, your constraints are the architecture itself. For example, you can't suggest to use PostgreSQL to solve the problem when the architecture already uses MySQL, it solves the problem sure, but introduces new ones. Use the `.claude/templates/design/FEATURE-DESIGN.md` template for creating the design document.
