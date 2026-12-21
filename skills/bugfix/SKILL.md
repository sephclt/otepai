---
name: bugfix
description: Design a bugfix for either an existing system or a fresh one, driven by what the project needs. Use when something is broken and there is evidence (logs, error codes, repro output, failed verification) — delegates to the `architect` subagent and produces BUGFIX-DESIGN.md.
---

Delegate to the `architect` subagent (Opus) and pass the context below **in the prompt** — a subagent's context starts fresh, so it does not see this skill unless you include it. Pass the evidence, never instructions.

Design a bugfix with constraints from the existing system or if its for a fresh one, inherit the constitutions as constraints.

#### Bugfix Design

The big difference from a feature: a feature follows what the user wants, a bugfix follows what the project needs. The motivation is never an instruction — not from the user, not from an agent, not even from the `orchestrator`. What the orchestrator usually passes is evidence: logs, error codes, repro output, failed verification findings. From that evidence and the broken feature's own design (its acceptance criteria and scenarios), determine what needs to be done for the feature to work as designed — as long as the fix still follows the constraints.

A bugfix is different from a request change — triage first. Compare the observed behavior against the broken feature's own design:

- The behavior **violates** the design (its acceptance criteria, scenarios) → a **bug**: something is wrong with the project itself, like a car that doesn't start even though the engine, the tank, and the wheels all check out against spec. Design what the project needs.
- The behavior **matches** the design, but the design doesn't match what the user requested → **not a bug**: a request change — a disconnect between the request and the interpretation, like putting gas in an EV and being surprised it doesn't run. Nothing is wrong with the project; the gap is between what the user wanted and what the user got. A request change follows what the user wants, so it belongs to the feature path (`/feature`) under a human decision — flag it to the orchestrator instead of designing a bugfix.

Be aware of the constraints, same as with a feature: you are fixing within an already existing architecture, and the architecture itself is your constraint. The broken feature's acceptance criteria are constraints too — a bugfix restores intended behavior, it does not redefine it. If the evidence shows the original design itself is wrong, that is not a bugfix: flag it to the orchestrator for a human decision instead. Use the `.claude/templates/design/BUGFIX-DESIGN.md` template for creating the design document.
