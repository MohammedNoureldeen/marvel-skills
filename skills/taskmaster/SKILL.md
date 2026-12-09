---
name: taskmaster
description: "Use when researching how existing GitHub repos or apps implement a feature so you can learn their architecture, extract proven patterns and edge cases, and design a clean-room MVP for your own app. For comparing known approaches without repo research, use strange; for building the MVP test-first, use stark."
---

# Taskmaster — Prior-Art Deep Dive & Clean-Room MVP Architect

Study how real apps solved the problem in actual code — not marketing READMEs — then distill the leanest clean-room MVP tailored to your app.

## Pick Mode

- **Scout & MVP Mode (default):** Given a feature goal, discover 3–4 real GitHub repos/apps, dissect their code, and output a clean-room MVP blueprint for the current workspace.
- **Compare Mode:** Given 2–3 named repos/apps, trace how each implements the target feature and recommend what to adopt vs skip.

---

## Step 1: Ground in Your App First (≤3 Lookups)

Before searching externally, inspect the local workspace (stack, language, framework, existing seams/patterns). If no workspace exists, state the assumed target stack in 1 line.

## Step 2: Scout 3–4 Diverse Reference Apps

Discover real, active open-source repos (via `gh search repos`, web search, or user-named targets) covering distinct archetypes:
1. **Minimal / Lightweight** — smallest clean implementation of the core idea.
2. **Battle-Tested Standard** — mature, widely adopted repo that already hit real-world edge cases.
3. **Modern / Alternative** — newer or different architectural angle *(optional 4th if a distinct paradigm exists)*.

Record each repo's **license** (`MIT`, `Apache-2.0`, `GPL`, etc.) before reading code.

## Step 3: Evidence-First Code Dissection (Summary-First, Bounded)

Read **actual source code** (via `gh api`, raw file fetch, or `git clone --depth 1` into a temp folder removed afterward) — cap at **≤5 key files per repo**. Never treat README claims as observed behavior.

For each repo, trace 4 things and cite exact `owner/repo:path`:
1. **Entry point & public seam** (API, hook, CLI, or UI trigger)
2. **Core data model & state flow** (types, storage, lifecycle)
3. **Key mechanism / algorithm** (the load-bearing 20% that makes it work)
4. **Hard-won guards & edge cases** (retries, race locks, error handling, or issues/comments revealing what broke in production)

Separate **Observed** (cited file/symbol), **Inferred**, and **Unknowns**.

## Step 4: Synthesize & Apply the MVP Scope Knife

Distill findings into an original **clean-room** design (adopt patterns and contracts; never copy-paste source files):
- **Converged Patterns:** What ≥2 apps independently solved the same way.
- **Overkill to Cut:** Enterprise/scale complexity the big repos needed that V1 does not.
- **Local Fit:** Map the minimal data model, public seam, and ≤4 vertical slices directly onto the user's app.

---

## Guardrails

| Temptation | Required Behavior |
|---|---|
| Summarizing READMEs instead of reading code | Cite exact `owner/repo:path` from real source files; tag unverified claims `[inferred]`. |
| Cloning huge repos or reading 50 files | Cap at 3–4 repos, `≤5` key files/repo, shallow clone only, delete temp clones on finish. |
| Copying code verbatim or ignoring licenses | Record licenses, design clean-room for the user's stack, and cut non-V1 bloat. |

## Output Contract

```markdown
## Prior-Art Dossier
| Repo (License) | Archetype | Core Mechanism (`repo:path`) | Adopt | Skip (V1 Overkill) |

## Converged Patterns & Hard-Won Traps
- **Patterns:** <≤3 mechanics shared across references>
- **Traps & Unknowns:** <≤3 edge cases seen in code/issues + remaining unknowns>

## Clean-Room MVP for Your App
- **Fits Into:** <local stack + exact seam/files>
- **Minimal Data & Interface:** <core types/schema/contract>
- **V1 Vertical Slices (≤4):** <ordered build steps>
- **Explicitly Cut from V1:** <≤3 deferred items>
- **Next Step:** <`stark` to build Slice 1 / `reed` for full plan / `strange` if trade-off remains>
```
