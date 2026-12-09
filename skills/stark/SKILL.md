---
name: stark
description: "Use when implementing a feature or bugfix test-first (vertical-slice TDD), or when building a fast throwaway prototype to answer a design or UI question."
---

# Stark — Vertical-Slice TDD & Rapid Prototyping

Ship working, verified behavior in tight vertical slices — or build a 1-command throwaway prototype to settle a design question fast.

## Pick Mode

- **Build Mode (default):** Production feature, bugfix, or behavior change → Vertical-Slice TDD.
- **Prototype Mode:** User wants to test whether a state model, algorithm, or UI feels right before committing → Throwaway Prototype.

---

## Build Mode — Vertical-Slice TDD

### 1. Name the Seam First
Identify the **public seam** (interface callers actually use) before writing tests. List each seam in 1 line (what it catches, what it misses). In interactive sessions, confirm if ambiguous; in autonomous runs, state and proceed.

### 2. Work in Vertical Tracer-Bullet Slices
One seam → one behavior → one test → minimal code → green → next slice. Avoid horizontal slicing (writing all tests up front against imagined internals).

For each slice:
1. **RED:** Write one focused test using **independent known-good literals** (never recompute expected values with production logic). Name the exact bug it catches.
2. **Verify RED:** Run the test and confirm it fails for the expected reason (assertion failure, or wrong/missing exception when testing an error contract).
   - *Guard test already passes?* Temporarily mutate the code to confirm the test can fail, then restore — never count an unverified green test as coverage.
3. **GREEN:** Write the smallest clean code to pass. Watch for error-contract regressions (e.g., swapping `float` for `Decimal` changing `ValueError` to `InvalidOperation`) and pin them with a slice.
4. **Verify GREEN:** Run the **full project test suite** (not just the single file). Report any failing test by name.
5. **Micro-Refactor:** Clean up obvious duplication or naming while staying green; save structural refactors for **`reed`** or **`daredevil`**.

### Test Quality Rules
- Test behavior through public interfaces; keep private internals and mocks out unless an external dependency is genuinely unavailable.
- One behavior per test ("and" in the test name → split it).

---

## Prototype Mode — Throwaway Spike

1. **State the single question** at the top of the file (e.g., *"Does token-bucket or sliding-window isolate noisy tenants better?"*).
2. **Clearly mark as throwaway** (`proto-*` filename, placed near the target or in scratch).
3. **One-command runnable:** Single CLI script (`node proto.mjs`, `python proto.py`) or self-contained HTML file — match the user's runtime.
4. **In-memory only, zero polish:** No DB setup, no test suite, no speculative abstractions.
5. **Surface state after every action** so the behavior is directly observable.
6. **Capture the verdict:** Fold the validated decision into real code (or spec/commit), then delete or isolate the throwaway file on a `prototype/<name>` branch.
