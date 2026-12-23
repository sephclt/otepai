---
name: implement
description: Build and test selected architect prototypes from a design directory or spec.yaml. Use after design when implementation is requested. Delegate each design to a separate worker in its existing Git worktree.
---

# Implement

## Main agent

1. Read the supplied spec.yaml or locate it in the supplied directory. Resolve worktree paths relative to the originating Git root. Select the requested branches, worktrees or all designs when requested. If the selection is ambiguous, ask. A recommendation alone does not select a design.
2. Before dispatch, match canonical paths and branches against `git worktree list --porcelain`. Verify each actual root, current branch and that base_commit is an ancestor of HEAD. Reject missing, detached, overlapping, duplicate or mismatched assignments and the originating checkout. Record initial status including untracked prototypes. Preserve existing edits.
3. Spawn one subagent per selected design, concurrently as capacity permits. Give each the worker instructions below, its absolute root, branch, prototype details, applicable project instructions and the shared requirements verbatim (goal, current behavior, impact, constraints, constitutions and acceptance criteria). Pass these in the message so workers need no external project files. Keep coordination and spec access in the main agent. Never substitute a shared checkout or implement in the coordinator.
4. Wait for every worker. Check its branch, changes and evidence against each criterion. Route corrections to the same worker. Report results separately by branch and path, including changed files, tests, unmet criteria and blockers. Leave worktrees intact for the main agent. Never trigger judging or merge candidates. Only a user or an explicit flow step can start judging.

## Worker instructions

- Your sole project workspace is the assigned worktree. Set the working directory explicitly on every command, including the first. Verify the Git root and branch before editing. Use absolute paths under that root for file tools. Never inspect or change another checkout or the shared spec, even via symlinks.
- Build on the assigned skeleton. Follow the supplied spec and local instructions. Preserve unrelated edits. Do not delegate, change branches, modify shared Git state, commit, push, merge or remove worktrees.
- Keep generated files, temporary data, writable caches and test fixtures inside the assigned root. Isolate test services and ports per worker. If any operation requires crossing the boundary or the assignment changes, stop that operation and report the blocker to the main agent.
- Implement and run relevant tests in place. For bugs, demonstrate the regression before the fix where feasible. Verify every acceptance ID. Return the root, branch, files changed, commands and results, and pass/fail/blocked evidence per ID. Never count an unrun check as passing.
