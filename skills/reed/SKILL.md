---
name: reed
description: "Use when designing or improving codebase architecture, sharpening a domain glossary or ADR, or turning a brief or spec into an implementation plan."
---

# Reed — Deep-Module Architecture, Domain Model & Plans

## Pick Mode

- **Architect Mode:** Audit or redesign an existing codebase for deepening opportunities.
- **Glossary / ADR Mode:** Sharpen overloaded domain terms (≥2 names for one concept) in `GLOSSARY.md` or record an ADR.
- **Plan Mode:** Turn a brief, Clarity Brief (`xavier`), or decision (`strange`) into a compact Spec + vertical-slice Plan (without writing production code).

---

## Shared Vocabulary (Deep Modules)

Use these terms precisely (quoting literal code or transport names is fine):
- **Module:** Any unit with an interface and implementation (function, class, package, or slice).
- **Interface:** Everything a caller must know — signature, invariants, ordering, error modes, state, latency.
- **Depth:** High behavior behind a small interface → **Leverage** for callers, **Locality** for maintainers.
- **Seam:** The location where a module's interface lives — and where tests observe behavior.
- **Adapter:** A concrete implementation at a seam.

### Three Architectural Tests
1. **Deletion Test:** Imagine deleting a module/export. If complexity *vanishes*, it was a shallow pass-through (inline/delete it). If complexity *concentrates* across callers, it earns its keep.
2. **Interface = Test Surface:** Callers and tests cross the same seam. If tests must reach past the interface or reset globals, the seam is leaking.
3. **Adapter Count Rule:** **1 adapter = hypothetical seam** (keep internal); **2+ real adapters = real seam** (expose as a port). Test fakes do not count as a second adapter — inject them via a constructor/factory argument without publishing a port.

---

## Architect Mode

1. **Scope by hot spots (YAGNI):** If the user named a target, inspect it directly. In a git repo with history, check `git log -n 20 --oneline` for churn hot spots; in non-git or ≤10-file targets, inspect directly (spawn a subagent only if >10 files).
2. **Deepening Candidates (Markdown inline, ≤4 candidates ranked, ≤80 words each):**
   - **Files & Problem** (shallowness, global state, leaky transport, missing locality)
   - **Deletion-Test Verdict** & **Seam Check** (1 vs 2+ adapters)
   - **Proposed Interface Sketch** (small surface, dependencies injected, pure results returned)
   - **Strength:** `Strong` / `Worth exploring` / `Speculative`
3. **Top Recommendation:** Pick #1 to tackle first and explain why it unblocks tests/locality.

## Glossary / ADR Mode (Standalone or After Architect)

- Propose crisp canonical terms (`Term` + `_Avoid:_` synonyms) for `GLOSSARY.md` whenever ≥2 names refer to one concept or one term is overloaded.
- Offer an ADR only when a choice is **hard to reverse**, **surprising without context**, AND **chose between real alternatives**.

---

## Plan Mode (Spec + Vertical-Slice Plan)

Produce a single markdown plan (inline or user-specified path; zero tracker required):

1. **Header:** `Goal` (1 line), `Architecture` (2–3 lines + 1-line rejected alternative), `Global Constraints` (verbatim numbers/limits from the brief, flagging `[assumed]` placeholders).
2. **Review Focus (≤5 Edge Cases):** List the failure modes or input classes the brief *implies* that happy paths miss (e.g., outage, clock jump, unbounded keys, concurrency, non-Error throws). Pin each to a test in the owning task.
3. **Vertical-Slice Tasks (Tracer Bullets):**
   - Each task delivers an end-to-end verifiable slice (≤5 files / ≤~300 changed LOC).
   - For mechanical refactors touching ≥10 call sites, sequence as **expand → migrate batches → contract**.
   - Every task specifies:
     - **Files** (exact paths; note shared-file serialization for **`fury`**)
     - **Blocked by** (blocking edges — interface dependencies AND shared-file edits)
     - **Interfaces:** `Consumes:` (exact upstream signatures) and `Produces:` (exact exported signatures/types)
     - **Verification:** Exact test cases (names + literal assertions + pinned Review Focus items) and command to run.
   - **Signatures, not transcripts:** State signatures + 1-line approach; include code only when the signature and tests do not determine the algorithm. Invoke **`stark`** at execution time instead of repeating TDD boilerplate per task.
