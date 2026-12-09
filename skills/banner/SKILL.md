---
name: banner
description: "Use when diagnosing a bug, failing test, crash, race condition, unexpected behavior, or performance regression before proposing or writing fixes."
---

# Banner — Scientific Root-Cause Debugging

Never patch symptoms. Build a **tight, red** feedback loop first, trace the true cause, fix once at the source, and prove it with fresh evidence.

## Safety First

- **Redact secrets:** Replace credentials/tokens/auth headers with `<REDACTED>` in all shown commands and outputs.
- **Guard against hangs:** Always run async, network, or concurrency repros with an explicit timeout (e.g., `node --test --test-timeout=3000`, `pytest --timeout=5`).

## Step 1: Build a Tight Red Feedback Loop (Required Gate)

Do not theorize or edit production code until you have **one fast, deterministic command** that goes **red** on the exact reported symptom.

Pick the lightest loop that reaches the bug:
1. **Failing test** at the real seam (unit/integration/e2e).
2. **Minimal repro script / CLI / curl** against the failing path.
3. **Captured trace replay** (payload, log, fixture) or **differential run** (old vs new).
4. **Stress / 100× loop** for flakes — raise reproduction rate until deterministic enough to debug.
5. **Automated `git bisect run`** for regressions between known-good and bad states.
6. **Perf baseline** (`performance.now()`, profiler, query plan) for slowdowns — measure before editing.

**Check the report, don't trust comments:** If the reported bug or a code comment does not reproduce against actual runtime behavior (or hinges on a naming/semantics ambiguity like `maxRetries` vs `maxAttempts`), report the discrepancy explicitly instead of blindly changing working code.

If you genuinely cannot build a loop, stop, list what you tried, and ask for a redacted trace, repro access, or temporary instrumentation.

## Step 2: Minimise

If the first repro is already minimal (single call / ≤10 lines), skip straight to Step 3. Otherwise shrink the red repro by cutting inputs, callers, or config until **every remaining element is load-bearing** (removing any one turns it green). This shrinks the hypothesis space and becomes your regression test.

## Step 3: Hypothesise & Instrument

- Generate **2–4 ranked, falsifiable hypotheses** (single-hypothesis anchoring misses coupled bugs):
  `If <X> is the cause, then <probe/change Y> will produce <Z>.`
- Probe one variable at a time at component boundaries. Prefer a debugger/assertion; if adding logs, tag every line with a unique prefix like `[DEBUG-a4f2]` so cleanup is one grep.

## Step 4: Fix at Root Cause & Verify

1. **Write the failing regression test at the real seam** (watch it fail for the right reason).
   - If no clean seam exists, note it as an architectural finding (hand off to **`reed`** after fixing).
   - If the bug was masked by another bug (test already passes), **mutation-check** the test by temporarily reverting the fix so you prove it can go red. Legitimate guard tests for already-working invariants may start green — label them as guard tests.
2. **Apply the minimal root-cause fix.** Bundle coupled state fixes only when evidence proves fixing one alone breaks the other. Log any unrelated bugs discovered along the way under `Out-of-Scope Findings` instead of silently expanding scope.
3. **Re-run the original un-minimised repro AND the full project test suite** (fresh run, exit code 0, ≥1 test passed).
4. **Cleanup:** Grep and delete all `[DEBUG-...]` logs and throwaway scripts. State the confirmed root cause in your final report / commit message.

## The 3-Fix Architectural Breaker

If **3 fix attempts fail** or each fix exposes a new bug elsewhere, **STOP**. Do not attempt Fix #4 — the architecture or shared state is wrong. Escalate to the user or invoke **`reed`** / **`strange`**.
