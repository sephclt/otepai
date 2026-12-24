# Local setup

Use this blueprint when a working application build and local development environment already exist. Follow the shared tool, smoke-test, evidence and handoff instructions in [control-api](../SKILL.md).

## Discover the existing application

1. Inspect the project instructions, manifests, README, route declarations, API specifications and existing clients. Identify the working directory, prerequisites, existing build/start commands, HTTP origin, readiness signal, local dependencies, authentication and shutdown procedure.
2. Trace the complete request path, including any database or queue. Confirm the local configuration uses intended test resources. A loopback API can still write to remote infrastructure.
3. If the build or development environment is missing, report the specific prerequisite and complete only the setup supported by known inputs. Leave infrastructure, service configuration and application code unchanged.

## Configure the collection

- Prefer the existing collection and its task runner. For a new setup use `api/` unless the project specifies another location. Derive one reusable request per selected operation from real contracts and fixtures. Preserve hand-written requests and requests used by tests.
- For a single local target keep verified literal loopback URLs when existing guards require them. Otherwise use a named `local.env` under the collection root and select it with `--env local`. Keep the base neutral in a multi-environment collection. Use test credentials or secret references only.
- Example for a documented local health route. Substitute the real origin and method. Never invent a route just to provide a probe.

  ```dotenv
  BASE_URL=http://127.0.0.1:3000
  ```

  ```yaml
  name: Local health
  method: GET
  url: ${BASE_URL}/health
  ```

- Map the project's existing interface to opening the collection, listing requests, selecting a matching TUI and running a single saved request headlessly. In Thought Bubble Core the current equivalents are `npm run posting`, `npm run --silent api:list`, `npm run --silent api:send -- messages/create` and `npm run --silent api:run -- messages/invalid-message`. The create command writes data. These commands are project examples, not dependencies for other stacks.

## Bound the smoke test

- Inspect occupied ports before launching. Reuse a matching stack only when ownership, checkout, destination and data isolation are clear. If needed, run the existing project launch command in a managed session, capture sanitized logs and track the session. Never replace an unrelated process.
- Follow the documented readiness timeout, or allow up to 90 seconds for startup. Confirm the expected route and dependency readiness, beyond an open port. Stop on startup failure. Keep probes local and avoid publishing ports.
- Prefer an existing safe read. For a write-only service, use a documented non-writing rejection against a disposable local fixture, or a specifically authorized disposable write. Record any expected state effects and the local observation mechanism. Do not reset shared data or run an entire suite to test connectivity.
- In cleanup, save diagnostics before stopping only run-owned processes. Confirm their listeners closed. Record how to reset disposable state, which services the operator owns and any state checks available to the later verifier.

Return the local commands, verified target, smoke observations and limitations to the shared handoff.

For optional VHS capture, identify how a verifier can own a fresh stack and a private Posting instance without taking over the operator's terminal. Document which local fixtures and response fields are safe on screen. Keep bearer values in the Posting process and pass only placeholders to the TUI. Reserve recorded suite execution for the downstream verifier.
