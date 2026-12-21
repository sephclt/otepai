---
name: scaffold
description: Design a scaffold for a fresh project. Use when starting a new project or system from constitutions — delegates to the `architect` subagent and produces SCAFFOLD-DESIGN.md.
---

Delegate to the `architect` subagent (Opus) then pass the context below **in the prompt** — a subagent's context starts fresh, so it does not see this skill unless you include it.

Design a scaffold for a fresh project with constitutions. If the user provided no constitutions, inform them first.

#### Scaffold Design

Used for fresh projects or new system in an existing platform. Since its fresh, constitutions will be set in place, unlike constraints that are based on existing architecture. Constitution are rules based on what we want the outcome. For example, if I say the use of MySQL is a constitution, this must be met throughout the project. Since fresh project tends to be big, slice it into features and run the `/feature` skill on each. Use the `.claude/templates/design/SCAFFOLD-DESIGN.md` template for creating the design document.
