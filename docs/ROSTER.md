# Marvel Skills Roster & Workflow Map (`v1.2.0`)

Every Marvel skill is a lean (`<100` lines), single-purpose `SKILL.md` anchored to one cognitive stance, with zero bash/CDN/tracker lock-in and pointer-first `Use when...` discovery.

## Active Roster (12 Skills)

| Character | Skill | Cognitive Stance | Primary Modes |
|---|---|---|---|
| **Marvel Router** | `ask-marvel` | Size-gate mission router | `S` (direct) / `Decision` / `Fuzzy` / Engineering workflows |
| **Professor X** | `xavier` | Bounded Socratic excavation | Grill Mode (M: 1 rd, L: 3 rds, ≤3 Qs) · Mentor Mode (3-rung ladder) |
| **Doctor Strange** | `strange` | Single-turn futures & pre-mortem | Line-1 Call · 2–4 viable options · 6-month pre-mortem · 1-way/2-way door |
| **Taskmaster** | `taskmaster` | Prior-art code archaeologist & MVP distiller | Scout & MVP Mode (3–4 GitHub repos → clean-room MVP) · Compare Mode |
| **Bruce Banner** | `banner` | Scientific root-cause debugging | Tight red loop · Minimise · 2–4 falsifiable hypotheses · 3-fix breaker |
| **Tony Stark** | `stark` | Vertical-slice builder & prototyper | Build Mode (seams + tracer-bullet TDD) · Prototype Mode (1-cmd spike) |
| **Hawkeye** | `hawkeye` | Precision QA & adversarial tester | Feature Mode (deep tests) · Regression Mode (≤2m critical paths) · Hunt Mode (6 attack vectors) · Live Mode (E2E) |
| **Reed Richards** | `reed` | Deep-module architect & planner | Architect Mode (deletion test, seams, glossary) · Plan Mode (Interfaces + Review Focus) |
| **Daredevil** | `daredevil` | Adversarial quality & truth gate | Review (2-axis) · Receive (anti-sycophancy) · Verify (5-step gate) · PR (visual + danger) |
| **Nick Fury** | `fury` | Multi-task / multi-agent coordinator | File-ownership graph · UTF-8 Ledger · Rulings-not-stalls · `Fog` · Serialized merge |
| **J.A.R.V.I.S.** | `jarvis` | Context continuity & env upgrades | Handoff Mode (portable pointers) · Retro Mode (checks > standards > nav) |
| **Shuri** | `shuri` | Agent-doc & skill engineering lab | 7 Laws: Pointer-first · RED→GREEN · Form↔Failure · Positive prompting · Pruning |

## Typical Workflows

```text
Small edit (≤3 files, reversible)
  └─► ask-marvel (S) ──► Execute directly (0 ceremony)

Idea → Ship
  └─► xavier (Clarity Brief)
        ├─► strange (if competing approaches)
        ├─► stark [Prototype] (if logic/UI needs a runnable check)
        └─► reed [Plan] ──► fury (or stark inline) ──► daredevil [Review + Verify + PR] ──► jarvis [Retro]

Bug / Flake / Performance Regression
  └─► banner (tight red loop → root cause → regression test) ──► daredevil [Verify] ──► jarvis [Retro]

Codebase Cleanup / Refactor
  └─► reed [Architect] (deletion test + top candidate) ──► stark [Build] ──► daredevil [Review + Verify]

Deep QA / Pre-Release Regression
  └─► hawkeye [Feature / Regression / Hunt / Live] ──► banner (if bugs found) ──► daredevil [Verify]

Learn from GitHub / Existing Apps → Add Feature MVP
  └─► taskmaster [Scout & MVP] (3–4 repos in code) ──► reed [Plan] (if multi-file) ──► stark [Build] ──► hawkeye [Feature]
```
