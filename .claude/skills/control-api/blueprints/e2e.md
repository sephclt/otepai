# E2E and remote setup

Use this blueprint for an existing external API, including an API-only repository with no backend source, build process or local infrastructure. Follow the shared tool, smoke-test, evidence and handoff instructions in [control-api](../SKILL.md).

## Establish the target

- Accept supplied endpoint lists, base URLs, tenant or account settings, headers, authentication, environment variables, approved test fixtures and restrictions. Reuse existing Posting collections, API documentation or specifications. Configure only the requested environments.
- Resolve the intended origin, path prefix, allowed operations and authorization for each environment independently. Confirm TLS, network, proxy or VPN prerequisites where relevant. Treat a production target as requiring explicit scope even for a read. An environment name grants no permission.
- Missing credentials can leave a configured but untested environment. Missing methods, parameter types, paths or payloads should be listed as gaps. Request clarification only where it affects correctness or authorization. Never guess values that could target real records.

## Create or refresh the collection

For OpenAPI 3.x, Postman v2 or Bruno, use `posting import --help` to check installed support. Import into a fresh private staging directory, review warnings, inspect generated authentication and remove sensitive values before merging. For example:

```sh
posting import -o "$RUN/import" openapi.yaml
```

Compare by operation, method and path. Reuse compatible definitions, flag conflicts and avoid duplicate requests on refresh. Preserve custom settings and review variable substitution, file references, captures and redirects. For a supplied endpoint list, write the equivalent `.posting.yaml` files directly. Do not silently convert unsupported specifications or activate an imported production URL.

Example for an operator-supplied E2E service with a public health route and a protected users route:

```text
api/
  posting.env
  e2e.env
  health/check.posting.yaml
  users/list.posting.yaml
```

Keep shared, non-sensitive settings in `posting.env`. Example `e2e.env` with a reference to an externally supplied secret:

```dotenv
BASE_URL=https://api.e2e.example.com
API_TOKEN=${E2E_API_TOKEN}
```

```yaml
name: Health check
method: GET
url: ${BASE_URL}/health
```

```yaml
name: List users
method: GET
url: ${BASE_URL}/users
headers:
  - name: Authorization
    value: Bearer ${API_TOKEN}
```

- Posting layers `posting.env`, `posting.local.env`, `e2e.env`, then `e2e.local.env`. The named local target `local.env` is distinct from private overrides. Exclude `*.local.env` and other private files from version control before using them. Flag already tracked secrets without printing values.
- Follow the supplied authentication scheme. Document secret sources and renewal requirements, including external token acquisition where needed. Keep secrets scoped to their destination. Do not add authorization headers to public or unrelated requests.
- Use `posting -c api --env e2e` for the operator and `posting run -c api health/check.posting.yaml --env e2e --json` for a permitted headless check. Check the effective target including private overrides, request variables and active UI session settings. Never default to a different environment if selection fails. If a local project forbids deployed calls, retain that rule and report remote testing as unavailable.

## Bound the smoke test

Choose a documented, authorized, non-mutating endpoint. Use a short finite timeout, avoid cross-origin redirects and never send credentials to an unconfirmed host. If safety or authorization is unclear, complete offline setup only. Report connectivity, authentication and response parsing separately. A public health response establishes no authenticated access. Do not provision remote resources, run the entire collection, change shared data or assume direct database access.

Return the exact environment selectors, credential prerequisites, any authorized follow-up reads, available logs or state observations and remaining gaps to the shared handoff.

Treat recording permission separately from endpoint access. For optional VHS capture, document the approved environment selector, recording-safe test tenant, actor aliases, permitted visible fields and retention constraints. If responses may include private data or policy requires operator approval for individual sends, leave unattended recorded execution unavailable. Never relax the endpoint allowlist, rerun a write for media or change the operator's session.
