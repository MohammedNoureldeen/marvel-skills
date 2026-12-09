<p align="center">
  <img src="assets/marvel-hero-banner.jpg" alt="Marvel Skills v1.0 — 10 Lean Agent Skills, Zero Bloat, Built with Antigravity" width="100%" />
</p>

<h1 align="center">🦸 Marvel Skills <code>v1.2.0</code></h1>

<p align="center">
  <strong>Assemble the right AI engineering superpower — without burning tokens or drowning in ceremony.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/skills-12%20heroes-0ea5e9?style=for-the-badge" alt="12 Skills" />
  <img src="https://img.shields.io/badge/footprint-714%20lines%20total-10b981?style=for-the-badge" alt="714 Lines" />
  <img src="https://img.shields.io/badge/lock--in-zero%20(pure%20markdown)-f59e0b?style=for-the-badge" alt="Zero Lock-in" />
  <img src="https://img.shields.io/badge/built%20with-Antigravity-8b5cf6?style=for-the-badge" alt="Built with Antigravity" />
</p>

<p align="center">
  Works from <strong>one single source of truth</strong> across <strong>Claude Code</strong>, <strong>Codex</strong>, <strong>Antigravity</strong>, and <strong>T3 Code</strong> on Windows, macOS, and Linux.
</p>

---

## ⚡ Why Marvel Skills?

Most AI skill packs feel like filling out tax forms just to fix a typo. Before writing Marvel `v1.0`, we audited **all 55 skills** across [`obra/superpowers`](https://github.com/obra/superpowers) (15 skills, 3,358 lines) and [`mattpocock/skills`](https://github.com/mattpocock/skills) (40 skills, 2,868 lines) and battle-tested them across **Claude Opus 5.5**, **Grok 4.7**, **Cursor Auto**, and **Gemini 4 Neon** on 5 real projects.

We kept **100% of their highest-leverage engineering superpowers** and killed every recurring annoyance:
- **Zero ceremony on small tasks** — A 3-file typo fix never triggers a 4-turn brainstorming ritual.
- **Zero endless grilling loops** — Strict round, question, and word budgets with `Default:` + `Risk if wrong` so `"yes"` stays fast *and* safe.
- **Zero platform lock-in** — Pure Markdown. No bash scripts that explode on Windows, no mandatory issue-tracker setup, no CDN HTML reports.
- **11× leaner** — **550 lines total** (average **55 lines/skill**) vs **6,226 lines** combined.

<p align="center">
  <img src="assets/marvel-benchmark-chart.jpg" alt="Token Discipline: 11x Leaner Than Combined Repos" width="100%" />
</p>

---

## 🗺️ The Mission Map

Not sure who to call? Start with **`ask-marvel`**. It sizes your task first — and if it's small, it tells your agent to skip all ceremony and just ship it.

<p align="center">
  <img src="assets/marvel-mission-map.jpg" alt="The Marvel Skills Mission Map" width="100%" />
</p>

```mermaid
flowchart LR
    Start([Your Task]) --> Router{ask-marvel<br/>Size Gate}
    Router -->|Small ≤3 files| Ship[⚡ Skip Ceremony & Ship]
    Router -->|Fuzzy Idea / Learn| X[🧠 xavier]
    Router -->|A vs B / Pre-Mortem| S[⏳ strange]
    Router -->|Learn from GitHub → MVP| TM[🎭 taskmaster]
    Router -->|Bug / Flake / Slow| B[🧪 banner]
    Router -->|Build TDD / Spike| T[⚙️ stark]
    Router -->|Deep Test / Regression| H[🏹 hawkeye]
    Router -->|Architecture / Plan| R[📐 reed]
    Router -->|Review / Verify / PR| D[⚖️ daredevil]
    Router -->|Multi-Task / Agents| F[🛡️ fury]
    Router -->|Handoff / Retro| J[🤖 jarvis]
    Router -->|Write / Tune Skill| SH[💎 shuri]
    X --> S
    X --> R
    TM --> R
    TM --> T
    R --> F
    F --> D
    B --> D
    T --> D
    H --> B
    H --> D
    D --> J
```

---

## 🦸 Meet the Roster (All 12 Skills Explained)

Every skill is a lean, single-purpose `SKILL.md` anchored to one sharp cognitive stance. Click any hero to inspect the full skill file.

### 🧭 Mission Control

#### 1. [`ask-marvel`](skills/ask-marvel/SKILL.md) — *The Size-Gate Mission Router* (`31 lines`)
- **Superpower:** Instantly sizes your request (`S` / `Decision` / `Fuzzy` / Engineering workflow) in ≤5 lines and sends you to the leanest hero — or straight to execution.
- **When to call:** You have a task and don't want to memorize which skill fits.
- **Try saying:**
  > `"Ask Marvel: I want to add multi-tenant billing but I'm not sure where to start."`
  > `"Ask Marvel: Fix the typo on the signup button."` *(Routes to **S** → skips all ceremony!)*
- **What you get:** A ≤5-line mission call (Class, Hero, 1-sentence reason) and immediate handoff.

---

### 🧠 Think & Decide

#### 2. [`xavier`](skills/xavier/SKILL.md) *(Professor X)* — *Socratic Mentor & Bounded Griller* (`69 lines`)
- **Superpower:** Reads your local context first (≤2 lookups), then draws out what you *actually* need without interrogating you forever. Hard-capped at **1 round (M)** or **3 rounds (L)**, **≤3 questions/round**, **≤150 words**.
- **Anti-rubber-stamp magic:** Every question pairs a recommended `Default:` with `*(Risk if wrong: ...)*` so you can reply `"go"` or `"2:B"` without blindly approving hidden traps. Also includes **Mentor Mode** (3-rung hint ladder + stuck rule).
- **Try saying:**
  > `"Use xavier: I want to build a local-first AI bookmark manager that reminds me why I saved links."`
  > `"Mentor me with xavier on designing a job queue without giving me the code first."`
- **What you get:** Crisp numbered questions → a compact **Clarity Brief** (Goal, Locked Decisions, `[assumed]` list, Explicit Non-Goals, Next Step).

#### 3. [`strange`](skills/strange/SKILL.md) *(Doctor Strange)* — *Trade-Offs, Pre-Mortem & One Clear Call* (`54 lines`)
- **Superpower:** Looks across 2–4 genuinely viable futures (always including **Minimal / Defer**), exposes how each fails **6 months from now**, labels **1-way vs 2-way door** reversibility, and commits to **one clear call on Line 1** — in a single turn (**≤350 words**, 0 unnecessary questions).
- **Try saying:**
  > `"Use strange: Should our SaaS app use webhooks or polling to sync Stripe billing state?"`
  > `"Use strange: Postgres vs Redis for our V1 multi-tenant rate limiter (4 Node servers, 1 week)."`
- **What you get:** Line-1 Call + Confidence → Futures Comparison Table → Top 2 Flip Conditions → Cheapest Experiment → Handoff Block.

#### 4. [`taskmaster`](skills/taskmaster/SKILL.md) *(Taskmaster)* — *Prior-Art Deep Dive & Clean-Room MVP Architect* (`75 lines`)
- **Superpower:** Photographic reflexes for open-source engineering — instead of guessing how to build a feature, Taskmaster scouts **3–4 real GitHub repos / apps** (minimal, battle-tested, modern), reads their **actual source code** (never README fluff, capped at ≤5 key files/repo with exact `owner/repo:path` citations & license checks), extracts converged patterns + hard-won edge cases, and distills a **clean-room MVP Blueprint** tailored directly to your app's stack.
- **Try saying:**
  > `"Use taskmaster: Deep-dive how top GitHub apps build a fuzzy command palette and give me a clean-room MVP for our app."`
  > `"Use taskmaster Compare Mode: Compare how Linear-style sync engines (Replicache, Zero, ElectricSQL) handle offline queues and design our V1."`
- **What you get:** Evidence-cited Prior-Art Dossier (with licenses) → Converged Patterns & Hard-Won Traps → Clean-Room MVP Blueprint (fits into your local seam, ≤4 vertical slices, explicit V1 cuts).

---

### 🛠️ Build, Fix & Design

#### 5. [`banner`](skills/banner/SKILL.md) *(Bruce Banner)* — *Scientific Root-Cause Debugging* (`52 lines`)
- **Superpower:** Refuses to guess or patch symptoms. Builds a **tight, red feedback loop** first (with timeout hang-guards and `<REDACTED>` secret hygiene), generates **2–4 falsifiable hypotheses**, instruments with greppable `[DEBUG-tag]` probes, locks in a regression test, and triggers a **3-Fix Architectural Breaker** so you never thrash on a broken design.
- **Try saying:**
  > `"Use banner: Jobs in queue.js sometimes hang waitUntilIdle() on retry and leak concurrency slots."`
- **What you get:** Verified root cause, clean minimal fix, mutation-checked regression test, full green suite, and zero leftover debug logs.

#### 6. [`stark`](skills/stark/SKILL.md) *(Tony Stark)* — *Vertical-Slice TDD & Rapid Prototyping* (`46 lines`)
- **Superpower:** Two fast engineering modes:
  - **Build Mode:** Names the public **seam** first, then ships one **vertical tracer-bullet slice** at a time (RED → Verify RED → GREEN → Full Suite → Micro-Refactor) with independent literal assertions and error-contract probes.
  - **Prototype Mode:** Builds a **1-command runnable, in-memory throwaway spike** that prints state after every action to settle a design question in minutes.
- **Try saying:**
  > `"Use stark: Fix the currency float-rounding bug and add (tenant_id, event_id) deduplication in etl.py."`
  > `"Use stark Prototype Mode: Build a 1-file Node spike comparing token-bucket vs sliding-window fairness."`
- **What you get:** Clean, minimal, refactor-proof tests + working vertical slices — or a runnable throwaway prototype with a captured verdict.

#### 7. [`hawkeye`](skills/hawkeye/SKILL.md) *(Hawkeye)* — *Deep Feature Testing, Fast Regression & Adversarial QA* (`87 lines`)
- **Superpower:** Never misses a weak point — proves real bugs through public seams **without** silently patching production code. Four precision QA modes:
  - **Feature Mode:** Reads a specific feature's entry points, contracts, and existing tests first → builds an ≤8-case Risk Matrix (happy path, boundaries, state/concurrency, auth, error contracts) → writes and runs real-seam tests.
  - **Regression Mode:** Maps the **top 5–8 highest-blast-radius critical paths** + recent `git diff`, runs a fast (`≤2 min`) targeted sweep, and adds lightweight smoke tests for any unguarded vital flow.
  - **Hunt Mode:** Attacks the feature across **6 adversarial vectors** (Boundaries/Precision, Malformed Inputs, Concurrency/State Abuse, Auth/Tenant IDOR, Downstream Failures, Contract/UI Drift) and turns every confirmed break into a failing repro test.
  - **Live Mode:** Exercises a running API, CLI, or browser app end-to-end and captures deterministic regression tests for confirmed failures.
- **Try saying:**
  > `"Use hawkeye Feature Mode on src/billing/ — read the feature, write deep tests, and report any bugs."`
  > `"Use hawkeye Regression Mode: run a fast regression on the most critical flows before release."`
  > `"Use hawkeye Hunt Mode on our checkout endpoint to find edge-case and concurrency bugs."`
- **What you get:** Exact test command + pass/fail summary, **Confirmed App Bugs** (with repro tests), Coverage Added, Top ≤3 Untested Risks, and clean handoff to `banner` if bugs are found.

#### 8. [`reed`](skills/reed/SKILL.md) *(Reed Richards)* — *Deep-Module Architecture, Domain Model & Plans* (`63 lines`)
- **Superpower:** Stretches complexity *inward* behind small, deep interfaces using three sharp architectural tests (**Deletion Test**, **Interface = Test Surface**, **1-vs-2 Adapter Count Rule**). Also handles lazy `GLOSSARY.md`/ADR domain modeling and turns briefs into vertical-slice plans with exact `Interfaces: Consumes/Produces`, `Global Constraints`, and `Review Focus` (top ≤5 edge cases pinned to tests).
- **Try saying:**
  > `"Use reed Architect Mode: Audit orderService.js for deepening opportunities."`
  > `"Use reed Plan Mode: Turn this rate-limiter brief into a vertical-slice plan with interfaces and review focus."`
- **What you get:** Ranked deepening candidates (≤4, ≤80 words each) + Top Recommendation, or an implementer-ready vertical-slice plan with zero boilerplate.

---

### 🚀 Ship, Coordinate & Evolve

#### 9. [`daredevil`](skills/daredevil/SKILL.md) *(Daredevil)* — *2-Axis Review, Feedback Triage, Verify Gate & PRs* (`69 lines`)
- **Superpower:** Four razor-sharp quality modes:
  - **Review Mode:** Two independent axes (**Standards + 12 Fowler Smells** vs **Spec & User Impact**) kept strictly separate so clean code never hides a broken feature.
  - **Receive Mode:** Anti-sycophancy feedback triage — verifies every comment against code first, pushes back on YAGNI, and clarifies unclear items before coding.
  - **Verify Mode:** 5-step fresh-command evidence gate (guards against stale runs and green-on-zero-tests).
  - **PR Mode:** Visual diff/tree summary + Before/After evidence + **1-way/2-way Merge Danger** + Blast Radius.
- **Try saying:**
  > `"Use daredevil Review Mode on this branch."`
  > `"Use daredevil Receive Mode to triage these 4 PR comments."`
  > `"Use daredevil PR Mode to write the PR description."`
- **What you get:** Honest, high-signal reviews, zero sycophancy, ironclad test proof, and scannable PR descriptions.

#### 10. [`fury`](skills/fury/SKILL.md) *(Nick Fury)* — *Multi-Task & Multi-Agent Orchestrator* (`65 lines`)
- **Superpower:** Runs multi-task plans cleanly across inline or parallel subagents using a **File-Ownership Task Graph** (parallelizes *only* disjoint files), a **UTF-8 Compaction Ledger**, **Rulings-not-stalls** (`Ruling: decision — why — cost if wrong`), a **`Fog:`** bucket for discovered out-of-scope bugs, risk-tiered model selection, and serialized conflict-safe merges.
- **Try saying:**
  > `"Use fury to execute docs/plans/rate-limiter-plan.md."`
- **What you get:** Continuous, compaction-proof execution with an exhaustive final report of `Rulings made`, `Deferred minors`, and `Fog`.

#### 11. [`jarvis`](skills/jarvis/SKILL.md) *(J.A.R.V.I.S.)* — *Session Handoff & Environment Retro* (`52 lines`)
- **Superpower:**
  - **Handoff Mode:** Compacts your thread into a portable snapshot (timestamp + staleness guard, Locked Decisions, **Rejected Paths & Dead Ends**, file/SHA pointers, Suggested Marvel Skills, `<REDACTED>` secrets) so switching models or threads loses zero momentum.
  - **Retro Mode:** Audits a finished session and upgrades your *environment* (mechanical mistakes → automated checks; judgement calls → `CODING_STANDARDS.md`; hunting friction → `AGENTS.md` pointers).
- **Try saying:**
  > `"Use jarvis Handoff Mode — I'm switching to a fresh Claude Opus thread to finish the migration."`
  > `"Use jarvis Retro Mode on this session."`
- **What you get:** Ready-to-paste handoff doc or severity-ranked environment upgrades.

#### 12. [`shuri`](skills/shuri/SKILL.md) *(Shuri)* — *Skill & Agent-Doc Engineering Lab* (`51 lines`)
- **Superpower:** Builds and tightens `SKILL.md`, `AGENTS.md`, and `CLAUDE.md` files using **7 empirically proven laws**: pointer-first `Use when...` descriptions, RED→GREEN baseline pressure testing across ≥2 model families, form-matches-failure, positive prompting, leading words, checkable done bounds, and aggressive no-op pruning.
- **Try saying:**
  > `"Use shuri to audit and tighten my custom deploy skill so it stops misfiring."`
- **What you get:** Tightened diff + RED baseline failures + GREEN multi-model verification evidence.

---

## 🎮 Quick Mission Playbooks

| Situation | Playbook |
|---|---|
| **Tiny concrete fix (≤3 files)** | `ask-marvel` → **Just ship it (0 ceremony)** |
| **Fuzzy greenfield idea → shipped V1** | `xavier` → `strange` *(if options)* → `stark` *(Prototype if unsure)* → `reed` *(Plan)* → `fury` → `daredevil` *(Review + PR)* |
| **Learn how top GitHub apps do X → add MVP** | `taskmaster` *(Scout & MVP)* → `reed` *(if multi-file)* → `stark` *(Build)* → `hawkeye` *(Feature QA)* |
| **Production bug / flaky test** | `banner` → `daredevil` *(Verify)* → `jarvis` *(Retro)* |
| **Deep feature QA / fast pre-release regression** | `hawkeye` *(Feature / Regression / Hunt)* → `banner` *(if bugs found)* → `daredevil` *(Verify)* |
| **Messy legacy god-module** | `reed` *(Architect)* → `stark` *(Build)* → `daredevil` *(Review + Verify)* |
| **Switching models or clearing context** | `jarvis` *(Handoff)* → paste into fresh thread |

---

## ⚡ 1-Command Install

### Windows (Claude Code + Codex + Antigravity + T3 Code)
Uses Windows directory junctions (no admin required) so edits in `skills/` sync instantly to all 4 tools:

```powershell
# Preview what will be linked
.\scripts\install.ps1 -DryRun

# Install into Claude Code, Codex, Antigravity, and T3 Code
.\scripts\install.ps1

# Or install selectively
.\scripts\install.ps1 -Target claude,codex

# Uninstall cleanly
.\scripts\install.ps1 -Uninstall
```

### macOS / Linux
Symlink the `skills/*` directories into your tool's skills folder:

```bash
# Claude Code (~/.claude/skills) · Codex (~/.agents/skills) · Antigravity (~/.gemini/antigravity/skills) · T3 (~/.t3/skills)
mkdir -p ~/.claude/skills
for d in "$(pwd)"/skills/*; do ln -sfn "$d" ~/.claude/skills/"$(basename "$d")"; done
```

### Claude Code Plugin Marketplace (Optional)
Includes [`.claude-plugin/plugin.json`](.claude-plugin/plugin.json) and [`.claude-plugin/marketplace.json`](.claude-plugin/marketplace.json) (`v1.2.0`) for native Claude Code plugin installation.

---

## 📚 Deep-Dive Docs

- [docs/BENCHMARK.md](docs/BENCHMARK.md) — Full cross-model empirical comparison (`obra/superpowers` vs `mattpocock/skills` vs Marvel `v1.0`) across Claude Opus 5.5, Grok 4.7, Cursor Auto, and Gemini 4 Neon.
- [docs/ROSTER.md](docs/ROSTER.md) — Cognitive stances, modes, and workflow map.

---

<p align="center">
  <em>Built and empirically battle-tested with <strong>Antigravity</strong>. Keep what earns its tokens. Delete the rest.</em>
</p>
