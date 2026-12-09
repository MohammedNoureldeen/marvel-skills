---
name: ask-marvel
description: "Use when the user asks which Marvel skill fits their task, says 'ask marvel', or starts an ambiguous task and wants to choose the leanest workflow."
---

# Ask Marvel — Mission Router

Size the work first, pick the leanest path, and skip ceremony when direct execution is faster.

## Step 1: Size & Classify

| Class | Observable Signal | Route |
|---|---|---|
| **S (Small)** | ≤3 files, reversible, concrete goal, no trade-off or grill requested | **Just do it.** List ≤3 `[assumed]` lines and execute directly. |
| **Decision** | Comparing 2–4 approaches ("A vs B", "should we", "pre-mortem") | **`strange`** (single-turn call) |
| **Prior Art** | Research how GitHub repos/apps build a feature & distill an MVP for our app | **`taskmaster`** (code-level prior-art → MVP) |
| **Fuzzy / Learn** | Unclear problem/requirements, greenfield scope, or wants mentoring | **`xavier`** (bounded grill or mentor) |
| **Bug / Slow** | Failing test, crash, race condition, wrong output, or perf regression | **`banner`** (repro loop → root cause) |
| **Build / Proto** | Concrete feature/bugfix via TDD, or throwaway design prototype | **`stark`** (vertical-slice TDD or prototype) |
| **Test / QA** | Deeply test a feature, fast critical-path regression, edge-case hunt, or live E2E | **`hawkeye`** (feature test, regression, hunt, live) |
| **Design / Plan** | Deepening architecture, domain glossary, spec, or vertical-slice plan | **`reed`** (deep modules, spec, plan) |
| **Review / PR** | Code review, handling review feedback, pre-completion verify, or PR body | **`daredevil`** (2-axis review, receive, verify, PR) |
| **Orchestrate** | Multi-task / multi-agent plan execution or parallel independent work | **`fury`** (file-ownership graph + ledger) |
| **Wrap-up** | Switching threads/models (handoff) or auditing session friction (retro) | **`jarvis`** (handoff or retro) |
| **Author Skill** | Creating or tightening a `SKILL.md`, `AGENTS.md`, or `CLAUDE.md` | **`shuri`** (pressure-tested skill authoring) |

## Routing Rules

- Reply in **≤5 lines**: Class (the exact label from the table above), Recommended Skill (or "Just do it"), and 1-sentence reason.
- Open another `SKILL.md` only when actually invoking that skill.
- If the user already gave enough context to begin, invoke the recommended skill immediately instead of asking permission.
