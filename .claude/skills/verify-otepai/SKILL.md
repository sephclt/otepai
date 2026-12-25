---
name: verify-otepai
description: Verify an Otepai feature or bugfix against its design contract in Focus or Worksheet. Exercise the Rust and WebAssembly quiz app with Chromium, retain evidence and report each acceptance result in YAML.
disable-model-invocation: true
---

When invoked directly, use this request: $ARGUMENTS

## Contract and checkout

Accept a spec file, design directory (append `spec.yaml`) or inline contract, plus the target checkout. Example: `/verify-otepai .agents/artifacts/design/quiz ../otepai-focus`. For multiple targets make independent runs. Resolve recorded worktree paths from the originating repository root. Check `git worktree list --porcelain`, canonical root, branch and `git merge-base --is-ancestor <base_commit> HEAD` against the assignment. In isolation use the supplied contract and absolute assignment without reading other checkouts. Stop on mismatch.

Read the contract, referenced rules and target's `format.md`. Ask about missing or contradictory expectations. Map every criterion and applicable constraint or constitution to an ID, fixture, action, observable expectation, comparator and evidence file before testing. Use the design as authority. Preserve local edits, fixtures and expectations. Do not repair the product.

## Run inside the target

- Check `Cargo.toml` for otepai-focus or otepai-worksheet. Create a fresh private directory with `umask 077; mkdir -p .agents/artifacts/verify/otepai; export RUN=$(mktemp -d "$PWD/.agents/artifacts/verify/otepai/run.XXXXXXXX")`. Keep all retained evidence, including logs, screenshots, downloaded files and probes, inside RUN. Exclude `.agents/artifacts/` from product changes and source hashes. Record UTC time, root, branch, HEAD, `git status --short -uall`, relevant source hashes including untracked files, fixture hashes, tool versions and nonsecret overrides.
- Require Rust 1.85+, Cargo, native linker, matching wasm32-unknown-unknown std and rust-lld or wasm-ld. With rustup the target setup is `rustup target add wasm32-unknown-unknown`. Check `rustc -Vv`, `cargo -V`, `chromium --version`, matching `chromedriver --version` and `/usr/bin/python3 -c 'import selenium; print(selenium.__version__)'`.
- Run `cargo build --offline` then `cargo test --offline` (180 seconds each). Build embeds browser assets and compiles WASM via build.rs. Capture each command's stdout, stderr and actual exit code separately under RUN. Never test stale binaries after a failed build.
- Inspect `tests/browser.py`. Run `TMPDIR="$PWD" /usr/bin/python3 tests/browser.py` (90 seconds) for existing coverage. Focus disables Chromium sandboxing. Only run that configuration in an isolated environment with trusted synthetic fixtures. Worksheet can use `OTEPAI_TEST_NO_SANDBOX=1` under the same conditions if needed. Protect existing Worksheet screenshots from overwrite using the capture procedure below.
- The harness starts its own launcher. For extra checks spawn `OTEPAI_BIND=127.0.0.1:0 target/debug/otepai-focus` or `target/debug/otepai-worksheet` with the same override. Read the printed URL within 10 seconds. Use Selenium ChromeDriver with a fresh temporary profile and download directory under target. Wait up to 10 seconds for enabled `#choose` and each expected transition. Reset via a fresh tab/profile. In finally quit the driver, terminate and wait for only your own processes. Remove disposable profiles after capture.

## Capture and compare

The harness deletes downloads. For evidence run a disposable copy of `tests/browser.py` under RUN in place of the ordinary invocation. Set its root variable (`root` or `ROOT`) to `Path.cwd()` from the target root. Set `artifacts = Path(os.environ["RUN"])`. Redirect Worksheet screenshots from target to artifacts. Keep assertions intact. Capture bytes before deletion and screenshots, relevant DOM text, exceptions and browser errors before teardown, including timeout paths. Retain the probe and logs. Use synthetic data and redact sensitive content.

Worked mapping for quiz AC3 only:

1. Send the absolute `examples/quiz.md` path to `#file`. Wait for Field notes. Choose B, then C before A, False, and type `Thin clouds drift east.` in the textarea. Focus advances with `footer .primary`. Worksheet uses `#questions section:nth-child(n)` and `.jump` for review.
2. Confirm `#progress` shows four answers. Capture review and click download twice (Focus review footer, Worksheet `#download`). Number the two iterations 1 and 2. In Focus save the completed answer bytes before comparison and unlink. In Worksheet save each returned `download()` value before asserting equality. Exclude the earlier blank download. Write `AC3-1.md` and `AC3-2.md` under RUN. On timeout preserve any partial file separately.
3. Run `cmp examples/answer.md "$RUN/AC3-1.md"` and repeat for AC3-2. Record both exits. A completed differing file fails. Missing evidence blocks unless a product failure was directly observed. Never normalize whitespace or substitute a previous file.

For other IDs inspect actual assertions. Add focused probes for gaps such as keyboard navigation, invalid replacement retaining the prior response, or safe rendering. A passing suite alone cannot verify unexercised behavior. For bugfixes repeat the same reproduction on an available authorized baseline and the fix. Disclose unavailable baseline evidence. Never switch the assigned checkout to another revision.

## Report

Write `$RUN/report.yaml` and return its path and summary. Use this structure, filling every field and repeating entries as needed. Evidence paths are relative to RUN. Include failed and unrun checks.

```yaml
run: {id: directory, utc: timestamp, target: absolute-path, branch: branch, revision: sha, environment: environment.log}
contract: source-or-inline-reference
commands:
  - {command: invocation, exit_code: null, log: command.log}
checks:
  - {id: criterion, expected: requirement, observed: observation, evidence: [], status: BLOCKED}
overall: BLOCKED
```

PASS requires evidence matching every required observation. FAIL denotes an observed mismatch. BLOCKED covers missing evidence, unavailable tools and unrun checks. Record reasons and use null for unavailable exits. Overall FAIL takes precedence over BLOCKED. Only a complete nonempty passing contract earns PASS.
