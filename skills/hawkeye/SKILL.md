---
name: hawkeye
description: "Use when deeply testing an existing feature, running a fast critical-path regression sweep, hunting adversarial edge cases, or testing a live app/API/CLI end-to-end. For test-first feature building, use stark; for root-cause fixing, use banner."
---

# Hawkeye — Deep Feature Testing, Fast Regression & Adversarial QA

Find real bugs fast through public seams — without modifying production code unless explicitly asked.

## Pick Mode

- **Feature Mode:** Read a specific feature and build deep automated tests covering its contracts and failure modes.
- **Regression Mode:** Run a fast (`≤2 min`) smoke & regression sweep over the app's highest-blast-radius critical paths.
- **Hunt Mode:** Actively try to break a feature or app with adversarial inputs, state abuse, and boundary attacks.
- **Live Mode:** Exercise a running app (HTTP API, CLI, or browser/E2E) through real user journeys and capture repro tests.

---

## 1. Feature Mode — Deep Feature Testing

1. **Read First (Zero Guessing):** Inspect the feature's entry points (routes, handlers, exported functions, UI components), data/error contracts, and existing tests before writing a line.
2. **Build a Risk Matrix (≤8 cases):** Map concrete behaviors across 5 buckets:
   - **Happy path** (core user/caller contract)
   - **Boundaries & invalid input** (empty, zero, negative, max size, malformed types)
   - **State & ordering** (retries, duplicates, partial failure, rollback)
   - **Auth & isolation** (unauthenticated, wrong role, cross-tenant access — skip if N/A)
   - **Error contracts** (exact status codes, exception types, error shapes)
3. **Write & Run Real-Seam Tests:** Test through the public seam using **independent known-good literals** (never recompute expected values with production logic). Match the repo's existing test runner and conventions.
4. **Separate App Bugs from Test Bugs:** If a test fails because production code is wrong, **keep the failing test as proof** (or mark it clearly in the report) and do not silently patch production code unless the user asked for fixes.

---

## 2. Regression Mode — Fast Critical-Path Sweep

1. **Map Top 5–8 Critical Paths:** Prioritize (a) recent `git diff` blast radius, (b) auth/session & permissions, (c) core money/data-write flows, (d) primary read/render routes, (e) startup/build/health checks.
2. **Execute Fast Target Suite (`≤2 min`):** Run existing critical-path tests first with per-test timeouts enabled. Confirm `≥1` test actually ran (guard against green-on-zero-tests).
3. **Patch Unguarded Vitals:** If a critical path has zero automated coverage, add a minimal, fast smoke test for it and run it fresh.
4. **Triage Clearly:** Report Pass/Fail per critical path with exact failing commands and whether each failure is a **new regression** or **pre-existing**.

---

## 3. Hunt Mode — Adversarial & Edge-Case Attack

Probe the target across the **6 Attack Vectors** (skip vectors that genuinely do not apply and note why):
1. **Boundaries & Precision:** `""`, `null`, `0`, `-1`, huge payloads, Unicode/emoji, DST/timezones, float/currency rounding.
2. **Malformed Inputs:** wrong types, missing required fields, extra unexpected keys, bad encodings/JSON.
3. **Concurrency & State Abuse:** double-submit/idempotency, illegal state transitions, out-of-order events, stale reads.
4. **Auth & Tenant Boundaries:** missing token, expired/low-privilege role, cross-tenant ID access (IDOR).
5. **Downstream Failures:** timeouts, 500s, dropped connections, empty or truncated responses.
6. **Contract & UI/API Drift:** silent `200 OK` on error, unhandled promise rejections, broken empty/error states.

Convert every confirmed break into a **minimal automated repro test** that fails on the current code.

---

## 4. Live Mode — Exploratory E2E Check

When a running server, URL, API, or CLI is available:
1. Run 3–5 real end-to-end user journeys (via HTTP client, CLI, or configured E2E/browser tool).
2. Capture status codes, exit codes, console/server errors, and broken state transitions.
3. Turn each confirmed failure into a deterministic automated test and clean up any created test records.

---

## Guardrails

| Temptation | Required Behavior |
|---|---|
| Echoing prod logic in assertions | Use independent known-good literals; verify new tests can fail. |
| Silently fixing prod code to get green | Report confirmed app bugs with failing repro tests; hand off fixes to **`banner`** or **`stark`**. |
| Running slow/flaky full suites blindly | Keep Regression Mode targeted (`5–8` critical paths, `≤2 min`), redact secrets (`<REDACTED>`), clean up fixtures. |

## Output Contract

```markdown
## Test Run Summary
- **Mode & Target:** <Feature / Regression / Hunt / Live> — <scope>
- **Command & Result:** `<exact command>` → <passed>/<total> (<runtime>)

## Confirmed App Bugs
- [<Critical/Important/Minor>] `<location>` — <symptom + repro test> *(or "None found")*

## Coverage Added & Remaining Risks
- **Added:** <test files + behaviors verified>
- **Top Untested Risks (≤3):** <gaps or env blockers>
- **Next Step:** <`banner` to fix bugs / `daredevil` to review / Ship>
```
