---
name: shuri
description: "Use when creating, editing, or tightening a SKILL.md, AGENTS.md, or CLAUDE.md so it triggers reliably and enforces behavior with minimal tokens."
---

# Shuri — Skill & Agent-Doc Engineering Lab

## The 7 Laws of Agent-Doc Design

1. **Pointer Before Body (`description:`):**
   - Start with `"Use when..."` and list **one trigger per distinct branch** (collapse synonyms).
   - Keep lore and workflow summaries out of `description:` — a workflow summary lets agents skip reading `SKILL.md`.
   - Route sibling skills positively (`For A-vs-B trade-offs, use strange.`) instead of stacking bans in the always-loaded line. *(Note: hosts with `allow_implicit_invocation: false` rely on explicit invocation or `ask-marvel`.)*

2. **Fail First, Then Write (RED → GREEN → REFACTOR):**
   - Run a **baseline pressure test** *without* the skill on a real task and record exact failures/rationalizations.
   - Write the smallest skill that fixes those observed failures.
   - Re-test across **≥2 model families** and tighten remaining loopholes. Untested advice is **sediment**.

3. **Match Form to Failure Mode:**
   - *Discipline breaks under pressure* → explicit budget + compact 3-row guardrail table.
   - *Wrong output structure* → fixed **Output Contract** (ordered slots).
   - *Conditional behavior* → **observable predicate** (`≤3 files`, `>5 files`, `0 call sites`), replacing vague qualifiers (`complex`, `small`, `large`, `as needed`).

4. **Prompt the Target, Not the Elephant:**
   - State the positive behavior you want (`Deliver The Call on Line 1`) instead of quoting forbidden phrases.
   - Use prohibitions only for hard guardrails that cannot be phrased positively, paired with their positive replacement.

5. **Leading Words Over Restatement:**
   - Collapse repeated multi-sentence explanations into sharp pretrained tokens (`tight`, `red`, `seam`, `pre-mortem`, `2-way door`, `tracer bullet`, `deletion test`).

6. **Checkable Completion & Aggressive No-Op Pruning:**
   - Every step ends on a clear done/not-done bound (`exit 0 and ≥1 test passed`, `≤150 words`, `≤4 candidates`).
   - Delete any sentence whose removal does not change model behavior vs default.
   - Keep repo-specific filenames and environment facts out of reusable skills.

7. **Protect Hierarchy with Progressive Disclosure:**
   - Keep `SKILL.md` under **120 lines** (target 40–90): in-file steps first, flat reference co-located beside its rule, branch-only reference in a sibling file behind a context pointer.

## Output Contract (When Authoring or Tightening a Skill)

Return: **diff** + **RED baseline failure list** + **GREEN evidence per model family**.

## Pre-Ship Checklist

- [ ] `description:` starts with `Use when...`, lists distinct branch triggers, and omits workflow summaries.
- [ ] Under 120 lines, zero platform-specific bash/CDN/tracker lock-in, zero repo-specific filenames.
- [ ] Zero vague qualifiers (`complex`, `appropriate`, `as needed`) without observable predicates.
- [ ] Every step has a checkable done bound; every prohibition is paired with a positive target.
- [ ] Tested on ≥2 model families (RED baseline vs GREEN with skill).
- [ ] Sibling `agents/openai.yaml` created and `ask-marvel` router updated.
