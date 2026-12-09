# Marvel v1.0 Empirical Benchmark & Cross-Repo Synthesis

Before building Marvel v1.0, we audited **all 55 skills** across **`obra/superpowers`** (15 skills, 3,358 lines) and **`mattpocock/skills`** (40 skills, 2,868 lines), and ran head-to-head empirical benchmarks across **Claude Opus 5.5 (`claudeAgent`)**, **Cursor Auto (`cursor`)**, **Grok 4.7**, and **Gemini 4 Neon** on **5 distinct projects**:

1. **`proj-a-buggy-ledger`** — JS wallet ledger with non-atomic transfer mutation & history bugs.
2. **`proj-b-messy-orders`** — Messy god-module (`orderService.js`) with tenant isolation leak, uncapped coupon stacking, and partial stock decrement.
3. **`proj-c-greenfield-limiter`** — Multi-tenant API Rate Limiter (4 Node servers, single Postgres, no Redis, <5ms p99, 2 engineers, 1 week).
4. **`proj-d-async-job-queue`** — Async job queue with coupled concurrency slot leak, `waitUntilIdle` early-resolve masking, non-Error throw hang, and `maxRetries` naming ambiguity.
5. **`proj-e-python-csv-etl`** — Python billing ETL with floating-point cent truncation (`$19.99` → 1998), error-contract edge cases (`"abc"`, `"Infinity"`, `$1.999`), and `(tenant_id, event_id)` deduplication.

---

## Head-to-Head Findings: `obra/superpowers` vs `mattpocock/skills`

| Domain | `obra/superpowers` Strengths | `mattpocock/skills` Strengths | Shared / Individual Failure Modes | How Marvel v1.0 Fixes & Fuses Both |
|---|---|---|---|---|
| **Routing & Discovery** | Clear workflow discipline | `ask-matt` flow map + context hygiene | Superpowers' all-caps hooks hijack small tasks; MattPocock's 40 skills & `disable-model-invocation: true` add heavy cognitive load. | **`ask-marvel`** S/M/L/Decision/Workflow router (`S` = 0 ceremony) + pointer-first `Use when...` descriptions. |
| **Grilling & Decisions** | Structured brainstorming | `grilling` frontier + `domain-modeling` | Endless grilling loops, wasted subagent spawns, stalling A-vs-B decisions behind questionnaires. | **`xavier`** (observable M/L budgets, Default+Risk, Admissibility Test) + **`strange`** (single-turn Line-1 Call, 6-month pre-mortem, 1-way/2-way door, ≤350w). |
| **Debugging & Verification** | `systematic-debugging` (repro first, 3-fix breaker) + `verification-before-completion` (5-step gate, mutation-checked regression tests). Caught hidden non-Error hang & disproved misleading comment! | `diagnosing-bugs` (tight red loop first, 10 loop tactics, 2–4 falsifiable hypotheses, `[DEBUG-tag]` probes, secret redaction). | Superpowers repeats Iron Law/Red Flags across 400+ lines & omits hang timeouts; MattPocock has no 3-fix breaker or non-interactive hypothesis bypass. | **`banner`** (<60 lines): secret redaction + hang timeout guard + tight red loop + naming-vs-semantics check + 2–4 falsifiable hypotheses + `[DEBUG-tag]` + mutation-checked regression + 3-fix breaker. |
| **TDD & Prototyping** | `test-driven-development` caught `Decimal`/`InvalidOperation` & `Infinity` error-contract regressions via "name the bug it catches" + full-suite run (10/10 tests). | `tdd` (38 lines!) nailed seams, vertical tracer-bullet slices, and anti-tautology literals. `prototype` nailed 1-cmd throwaway spikes. | Superpowers spends ~40% of 330 lines on persuasion/dogma & lacks guard-test mutation guidance; MattPocock's `tdd` missed error-contract probes and forced interactive seam confirmation; `prototype` pushed HTML over CLI. | **`stark`**: Build Mode (seams + vertical slices + literal assertions + error-contract probes + mutation-check for guard tests + full suite) + Prototype Mode (runtime-native 1-cmd throwaway spike). |
| **Architecture, Specs & Plans** | `writing-plans`: `Interfaces: Consumes/Produces`, `Review Focus` (top 5 edge cases pinned to tests), `Global Constraints`, signatures-not-transcripts. | `codebase-design` + `improve-codebase-architecture`: Deletion Test, Interface = Test Surface, 1-vs-2 Adapter rule, `GLOSSARY.md` + 3-gate ADRs, vertical-slice tickets with blocking edges. | Superpowers repeats 5-step TDD/commit boilerplate per task & assumes git/worktrees; MattPocock requires `/setup-matt-pocock-skills` tracker, CDN HTML reports, and subagent spawns for 65-line files. | **`reed`**: Architect Mode (Deletion Test, Adapter rule, markdown-first, lazy Glossary/ADR) + Plan Mode (Interfaces, Global Constraints, Review Focus, vertical slices with file-ownership blocking edges, zero tracker required). |
| **Code Review, Receive & PR** | `receiving-code-review` (anti-sycophancy, YAGNI pushback, clarify-before-coding) + `requesting-code-review` severity gating. | `code-review` (2-axis Standards+Fowler Smells vs Spec kept separate) + `pr` (visual summary + Before/After evidence + 1-way/2-way door + blast radius). | Superpowers lacks a 2-axis schema and PR template; MattPocock lacks a receive-feedback protocol and over-spawns subagents on tiny diffs. | **`daredevil`**: 4 crisp modes (2-axis Review re-graded by user impact · Anti-sycophancy Receive · 5-step Verify gate with ≥1 test guard · Visual PR body). |
| **Orchestration** | Compaction-surviving ledger, `Ruling:` lines, 4 hard stops, brief-as-file, no worker subagents, model tiering. | Task-graph frontier, integration branch, context pointers, `wayfinder` fog-of-war. | Superpowers' bash scripts break on Windows (WSL paths, stripped exec bits, CRLF, PowerShell 5.1 ANSI mangling) & run strictly serial; MattPocock hits `index.lock` conflicts on shared-file parallelism and stops without tracker setup. | **`fury`**: File-ownership task graph (parallel only on disjoint files), UTF-8 ledger, Rulings-not-stalls + `Fog`, risk/model tiering, serialized deterministic merges, zero bash/tracker lock-in. |
| **Handoff, Retro & Skill Authoring** | `writing-skills` (RED→GREEN pressure testing, CSO descriptions, form↔failure). | `handoff` (timestamp + staleness + pointers + redaction), `retro` (env-first checks > standards > nav), `writing-for-agents` (context pointers, leading words, positive prompting, no-op pruning). | `handoff` hardcoded `%TEMP%` and `disable-model-invocation`; `writing-skills` was 399 lines of dogma. | **`jarvis`** (flexible Handoff + env-first Retro) + **`shuri`** (7 fused laws of empirical, lean skill authoring). |

---

## Token Footprint Comparison

| Suite | Skills | Total Lines | Avg Lines / Skill | Platform / External Dependencies |
|---|---:|---:|---:|---|
| `obra/superpowers` | 15 | 3,358 | 224 | Bash scripts, git worktrees, session-start hooks |
| `mattpocock/skills` | 40 | 2,868 | 72 | Issue tracker setup, CDN Tailwind/Mermaid HTML |
| **Marvel `v1.0.0`** | **10** | **550** | **55** | **None (pure markdown, Windows/macOS/Linux native)** |
