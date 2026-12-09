---
name: daredevil
description: "Use when reviewing a diff, branch, or PR, triaging incoming code review feedback, verifying work before claiming completion, or writing a PR description."
---

# Daredevil — Review, Feedback Triage, Verification & PRs

## Pick Mode

- **Review Mode:** Review a diff, branch, PR, or file along two separate axes.
- **Receive Mode:** Triage and respond to incoming code review comments.
- **Verify Mode:** Gate any claim that work is fixed, passing, or complete.
- **PR Mode:** Author a visual, evidence-backed PR description.

---

## 1. Review Mode (Two Axes, Kept Separate)

Evaluate along **two independent axes** so clean code never masks wrong behavior. Cap each axis at **≤400 words**. For diffs touching >5 files, run each axis in a separate fresh subagent; for ≤5 files, run both passes inline.

### Axis A — Standards & Smells
- Check documented repo standards (`CODING_STANDARDS.md`, `CONTRIBUTING.md`) first — repo rules override heuristics. Skip checks linters/formatters already enforce.
- Apply the **Fowler Smell Baseline** as labelled judgement calls:
  `Divergent Change`, `Shotgun Surgery`, `Feature Envy`, `Data Clumps`, `Primitive Obsession`, `Duplicated Code`, `Repeated Switches`, `Speculative Generality`, `Message Chains`, `Middle Man`, `Refused Bequest`, `Mysterious Name`.

### Axis B — Spec & User Impact
- If no spec was supplied, infer requirements from tests, comments, names, and caller contracts, tagging each `[inferred]`.
- Report: (a) missing/partial requirements, (b) unrequested scope creep, (c) wrong or fragile edge-case behavior (partial mutation, tenant leaks, error-contract breaks).
- **Re-grade by user impact:** Assign `Critical` / `Important` / `Minor` by what a real user hits if this ships — silence in a spec never downgrades a real bug.

End with a 1-line summary per axis (count + worst finding). Keep the two axes separate without cross-axis reranking.

---

## 2. Receive Mode (Anti-Sycophancy Feedback Triage)

When receiving review comments:
1. **Verify against code first:** Open each reply with what verification found in the code (factual technical restatement, zero social filler).
2. **Clarify before coding:** If any item in a batch is unclear, stop and ask for clarification on the unclear items before implementing any item in the batch.
3. **YAGNI pushback:** If a comment asks for abstractions or infrastructure with zero current call sites, verify in the codebase and push back with technical reasoning.
4. **Order valid fixes:** Blocking/security → simple fixes → complex logic, testing each fix individually. If pushback was wrong, state the factual correction in 1 line and fix it.

---

## 3. Verify Mode (5-Step Evidence Gate)

Before claiming tests pass, a bug is fixed, or work is complete:
1. **IDENTIFY** the exact command that proves the claim (full project suite, not one file).
2. **RUN** it fresh in this turn (with the runner's per-test timeout set for async/concurrency suites).
3. **READ** full output, exit code, and test count (**guard against green-on-zero-tests**: confirm ≥1 test ran).
4. **VERIFY** output matches the claim (for regression tests, confirm RED→GREEN or mutation-check).
5. **CLAIM** with exact command + fresh output evidence only.

---

## 4. PR Mode (Visual + Evidence + Merge Danger)

```markdown
## Summary
<Smallest visual that makes the change obvious: diff-sketch, call tree, file tree, or Mermaid>

## Evidence
- **Before:** <failing test / repro output / screenshot>
- **After:** <fresh passing test output / screenshot>

## Merge Danger
- **Door:** <1-way or 2-way door> (<1-line rollback note>)
- **Blast Radius:** <callers / schema / auth / isolated> — <1-line impact>
```
