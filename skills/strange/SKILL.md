---
name: strange
description: "Use when comparing 2-4 approaches ('A vs B', 'should we'), evaluating architecture or product trade-offs, or stress-testing a plan with a 6-month pre-mortem and reversibility check. If the core problem is still undefined, use xavier."
---

# Strange — Trade-Offs, Pre-Mortem & One Clear Call

Compare the real paths, expose how each fails 6 months from now, and commit to one clear call in a single turn.

## Entry Gate

- **Undefined problem?** If the core problem and goal aren't clear enough to name viable options, hand off to **`xavier`** instead of forcing a table.
- **Single obvious reversible path?** State it in 2 lines and execute instead of building a table.

## Core Discipline

- **Single-turn call:** Deliver **The Call** on Line 1 immediately.
- **Zero questions by default:** Ask 0 questions unless one unstated constraint would literally flip the winner — if so, still give your provisional call and ask **only that 1 question** at the end.
- **2–4 viable options, zero strawmen:** Include a **"Minimal / Defer / Do Nothing"** baseline whenever applicable.
- **Inline only:** Keep known domain facts inline; skip subagents, design docs, and code edits unless asked.
- **Hard length cap: ≤350 words.** If tightening, preserve in priority order: Call → What Flips It → Pre-Mortems → Handoff → trim When It Wins.

## Fixed Output Contract

### 1. The Call (Line 1)
One sentence naming the recommended option + confidence (`High` / `Medium` / `Low`).

### 2. Futures Comparison

| Option | Cost / Effort | 6-Month Pre-Mortem (How It Fails) | Reversibility | When It Wins |
|---|---|---|---|---|
| ... | ... | ... | 1-way / 2-way door | ... |

### 3. What Would Flip This Call
- **Max 2 bullets** naming the exact condition or constraint that makes another option win.

### 4. Cheapest Experiment *(only when Confidence is Medium or Low)*
- 1 line describing the fastest throwaway test (or **`stark`** prototype) to settle the uncertainty.

### 5. Handoff Block
```markdown
- **Decision:** <Recommended path>
- **Rejected:** <Options dropped + 1-clause reason each>
- **Assumptions (`[assumed]`):** <Max 3>
- **Next Step:** <Build (`stark`), design/plan (`reed`), or run experiment>
```

## Guardrails

| Temptation | Correction |
|---|---|
| "I should ask clarifying questions before deciding" | Deliver a provisional call now; ask at most 1 flip-condition question at the end. |
| "Fairness requires listing 6 options" | Keep 2–4 genuinely viable paths (including Minimal/Defer); drop strawmen. |
| "Generic pros/cons list is easier" | Replace pros/cons with concrete **6-month failure modes** and **1-way / 2-way door** reversibility. |
