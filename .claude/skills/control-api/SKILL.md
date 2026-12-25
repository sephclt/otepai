---
name: control-api
description: Set up or refresh Posting for agent access to an existing local API or a remote environment described by endpoints and settings. Prepare supervised and headless access, optional VHS recording of a dedicated Posting TUI, and a handoff for verification skill creation. Use for integration setup only.
disable-model-invocation: true
---

When invoked directly, use this request: $ARGUMENTS

# Set up API control

Leave a reusable Posting collection, environment configuration and a project-local reference that `/create-verify-skill` can discover. Stop after a bounded setup smoke test and handoff. Do not spawn agents, build application infrastructure, deploy, generate a verifier or evaluate feature acceptance criteria. For ordinary API calls use the project's existing workflow.

## Select the blueprint

Work from the supplied project or API workspace. Inspect its instructions, requested targets, existing collections, environment names, tooling and any prior `.agents/control-api.md`. Resolve ambiguity about the intended destination before sending anything. Read only the applicable blueprints. Resolve their paths and the VHS template relative to `${CLAUDE_SKILL_DIR}`.

| Target | Read |
| --- | --- |
| An application with an existing local build and development environment | [Local setup](blueprints/local.md) |
| An accessible service, endpoint list or API-only workspace, including E2E, staging and production | [E2E setup](blueprints/e2e.md) |
| Explicitly requested local and remote targets | Both blueprints |

For hybrid setups share request files only where routes, payloads and authentication are compatible. Keep destinations explicit and credentials separate. Preserve existing local-only restrictions. Use separate collections when a shared request could leak credentials, change behavior or weaken a destination guard.

## Prepare the tools

1. Check `posting --version`, `posting remote --help`, `posting run --help` and `posting remote skill`. Require the v3 capabilities used by the integration. The older Python CLI may have the same executable name. Use a JSON processor such as Python or jq. Only the recorded mode needs Bash, tmux, a monospace font, Charmbracelet VHS v2, FFmpeg and ffprobe. Check `tmux -V`, `vhs --version` (or `vhs2 --version`), `ffmpeg -version` and `ffprobe -version`. Missing recording tools leave ordinary access available.
2. Prefer compatible installed tools and project-pinned versions. Check a fresh login shell and the Go binaries directory if a tool is absent. Where installation is authorized, use the platform package manager for system dependencies and prefer the official VHS v2.0.1 binary. Keep older installations alongside it under distinct names. For a Go installation use the following commands in a private bin directory if necessary. Confirm commands resolve in the shell agents actually use.

   ```sh
   go install github.com/darrenburns/posting/v3/cmd/posting@v3.0.0-beta.1
   go install charm.land/vhs/v2@v2.0.1
   export PATH="$(go env GOPATH)/bin:$PATH"
   ```

3. Create a fresh private setup directory. Keep setup artifacts out of product changes and version control. Use a new directory for each attempt.

   ```sh
   umask 077
   mkdir -p .agents/artifacts/control-api
   RUN=$(mktemp -d "$PWD/.agents/artifacts/control-api/$(date -u +%Y%m%dT%H%M%SZ)-XXXXXX") || exit 1
   export RUN
   posting remote skill > "$RUN/using-posting.md"
   ```

4. Confirm the command succeeded and the generated frontmatter names `using-posting`. Install it at `.claude/skills/using-posting/SKILL.md` if missing. On refresh compare first, keep identical files untouched and preserve local edits. Reconcile conflicts explicitly. Read the resulting skill before any smoke call.
5. Follow the selected blueprint to configure the target. Reuse project commands or native Posting. Add a small project-native adapter only when needed for safe target selection or structured output. Keep unrelated code, user requests, environment overrides and existing tests intact. Avoid duplicate generated files on repeat setup.

## Expose ordinary access and opt-in recording

Document concrete commands for this project. The examples below use a collection root `api`, a named environment `e2e` and a reviewed health request. Substitute the selected blueprint's actual values. Omit `--env` only for a verified safe default.

- **Supervised.** The operator opens `posting -c api --env e2e`. Never launch a fullscreen UI automatically. Discover windows with `posting remote list --json`. Compare canonical collection paths, require an explicit matching PID when ambiguous and ignore unrelated windows. Check `posting remote env --instance "$PID"` and `posting remote requests --instance "$PID"`. Environment names alone cannot establish the destination when session overrides exist.
- **Remote send.** For an authorized safe probe, use `posting remote send --instance "$PID" --yaml - --json < api/health/check.posting.yaml`. This submits reviewed YAML without reusing unsaved tab edits. Never send the active tab implicitly or switch the user's environment. If human approval is required, prepare a preview with `posting remote open` and let the operator send. Correlate `posting remote response --instance "$PID" --json` with that interaction.
- **Headless.** Use `posting run -c api health/check.posting.yaml --env e2e --json`. The path is relative to the collection root. Headless runs load their own environment independently of the TUI. Use this mode for ordinary unattended and bulk work.
- **Automatic selection, if offered.** Prefer one confirmed matching window. With no match, use headless only for the same authorized target. Stop on failed discovery, ambiguity or an environment mismatch. Never substitute headless for a requested UI observation.

Preserve the actual mode, target, method, process exit, HTTP status, body and errors separately. Remote sends return exit 0 and outcome `done` even for HTTP errors. Headless results are under `results[]` and HTTP errors normally produce exit 1. Inspect `response.statusCode` and parse `response.body` when JSON. A missing response cannot establish an HTTP rejection. Preserve useful error responses even on nonzero exit. Leave expected business outcomes to the verifier.

## Smoke-test the setup and prepare evidence

- Validate collection syntax, environment resolution, target restrictions and required credential references first. Use a bounded timeout and one reviewed, safe request per authorized target and mode being checked. Prefer a side-effect-free health check. Avoid collection-wide runs, unsolicited mutations and automatic retries. If a suitable probe or permission is missing, complete static setup and report the gap.
- Confirm headless results are machine-readable. Check remote access only with a matching, available window. Record observed capabilities, errors and untested paths separately. Mocked output can validate formatting only.
- Exercise VHS with synthetic data only. A successful render establishes tool readiness. It cannot establish that Posting or an endpoint was observed.

  ```bash
  cd "$RUN"
  cat > setup.tape <<'TAPE'
  Output setup.mp4
  Set Shell bash
  Set Columns 100
  Set Rows 24
  Hide
  Type "echo synthetic setup check"
  Enter
  Wait+Screen@10s /synthetic setup check/
  Show
  Sleep 500ms
  Screenshot setup.png
  Sleep 1s
  TAPE
  VHS=$(command -v vhs2 || command -v vhs)
  "$VHS" setup.tape
  ffprobe -v error -show_entries stream=codec_name,duration setup.mp4
  test -s setup.png
  ```

## Prepare the recorded mode for handoff

Use [the VHS template](templates/verification.tape) to document the recorder interface or configure a project adapter. Keep case generation, assertions and suite execution with the downstream verifier. Do not launch a TUI as a side effect of setup. Preserve the default access rules.

1. Reserve `--record-tui` for an explicit request. It allows a dedicated session only where project policy and the selected blueprint permit it. Verify that every visible request, response, header, error and actor label is safe to record. Use disposable fixtures and secret references, disable history and value previews, and isolate runtime sockets and configuration. Block capture when safe display cannot be established. Keep output private and never upload it automatically.
2. Specify a fresh private tmux server with a generated socket name using only letters, numbers and hyphens, a fixed 160×48 session named `verify`, Posting above a four-line progress pane and no user startup hooks. Match the owned PID to the canonical collection and approved environment. Provide optional read-only live viewing with `tmux -L "$socket" attach-session -r -t verify`. VHS runs unattended and observes this same real TUI. It cannot recover earlier interactions from a standalone window.
3. Replace `{socket}` with the safe generated name and `{cases}` with one pair per planned case, such as `Wait+Screen@60s /Case 001 done|HALTED/` then `Screenshot frames/001.png`. Keep all user input and request data out of the tape. Run `vhs verification.tape` in the fresh output directory. Require the recorder to observe `VERIFY READY` and enter the first wait before traffic. Document the pinned VHS version and the readiness signal used by the adapter.
4. Define the interface for sequential, reviewed `posting remote send --instance PID --yaml - --json` calls. Require matching fresh `remote response` evidence from that PID. No implicit tabs, fallback, automatic retries or replay for capture. Show the case number, actor alias, operation, expected and actual status and verdict. Publish the numbered completion marker after comparison. Wait until VHS acknowledges that frame and leave the verdict readable before advancing.
5. Specify `VERIFICATION COMPLETE` or `HALTED`, bounded waits and cleanup of owned processes even after interruption. Check recorder exit, playable MP4, actual PNGs and a case timeline tied to sanitized machine results. Discard frames for unrun cases. Report missing or unsafe media separately from HTTP failures. Keep unit and storage probes outside the Posting UI.

## Hand off and stop

Create or refresh `.agents/control-api.md` in the target project. Preserve custom guidance and keep changing run details in the private setup directory. Include:

- Applied blueprints, project identity, collection roots, request inventory and configuration sources.
- Environment names, authorized destinations, credential variable names, prerequisites and restrictions.
- Existing lifecycle commands where applicable, readiness checks, cleanup ownership and available state probes.
- Exact listing, TUI, remote, headless and evidence commands, including working directory, selection rules, explicit recording flag, live observer command, readiness, failure and cleanup semantics.
- Which capabilities were exercised, which remain unobserved and any blockers.

Report the handoff path, changed files, smoke outcomes and private evidence location. Leave `/create-verify-skill` to a separate invocation. The generated `/verify-<app-name>` owns agent instructions, case selection, assertions, verification artifacts and verdicts.
