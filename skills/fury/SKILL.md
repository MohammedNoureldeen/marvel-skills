---
name: fury
description: "Use when executing a multi-task plan, coordinating parallel subagents across independent tasks, or finishing and integrating a multi-commit feature branch."
---

# Fury — Multi-Task & Multi-Agent Orchestrator

## Step 0: Preflight & Environment Safety

- **Platform-native only:** Use native shell commands (PowerShell/Node/Python) and UTF-8 files — zero Unix-only helper scripts or executable-bit assumptions.
- **Git check:** If the directory is not a git repo, run in place. Run `git init` + baseline commit only if the user or plan explicitly requests worktrees/branches (log as a `Ruling:`).
- **File-Ownership Graph:** Map every task's **files** and **interfaces**. Two tasks run in parallel **only if** their file sets and shared state are completely disjoint. If multiple tasks edit one god-file, run **Task 0** serially to add characterization tests and split files first.

## Step 1: Plan-Scoped Ledger (Compaction Memory)

Track state in one UTF-8 markdown ledger (e.g., `.marvel/ledger-<plan>.md` or in-run scratch) so compaction never causes duplicate work:

```markdown
# Ledger — <plan name>
- T1: complete (<base7>..<head7>, tests: `<cmd>` → <N>/<N> pass)
- Ruling: <decision> — <why> — <cost if wrong>
- Fog: <discovered unscoped bug/issue parked for human review>
- Deferred Minor: <1-line non-blocking review note>
```

After compaction, trust the ledger and `git log` over memory.

## Step 2: Execution Strategy (Inline vs Subagents)

- **Subagents:** Use when the plan has **≥4 tasks AND some frontier holds ≥2 disjoint tasks**. Dispatch one fresh subagent per ready frontier task.
- **Inline:** Otherwise execute sequentially with **`stark`**, updating the ledger per task, then run **1 fresh-context whole-branch review** (**`daredevil`**).

### Subagent Dispatch Contract (Max 5 Items)
Pass pointers, never pasted session history:
1. One-line project context + target directory/branch.
2. Path to the task brief (or exact task block + `Global Constraints`).
3. Upstream `Interfaces` / relevant `Ruling:` lines only.
4. **No-subagents rule:** Workers execute directly without spawning helper or reviewer subagents.
5. **Compact return contract:** `STATUS (DONE | BLOCKED | NEEDS_CONTEXT) | commits/files | 1-line test summary | concerns`.

### Model & Gate Tiering
Name the model explicitly where the host supports it. When a task matches multiple tiers, **use the highest matching tier**:
- **Mechanical / isolated tasks:** Fast/cheap tier + automated test gate (`≥1` test passed, exit 0).
- **Bug / security / integration tasks:** Standard/strong tier + targeted **`daredevil`** review (fix loop **capped at 2 rounds**, then rule & park).
- **Final whole-branch review:** Strongest available model, followed by **at most 1 fix pass** (RED→GREEN per Critical/Important finding; park Minors in ledger).

## Step 3: Rulings, Not Stalls

Execute continuously across tasks. Resolve minor ambiguities against the spec, append a `Ruling:` line to the ledger, and keep moving. Park newly discovered out-of-scope bugs under `Fog:` instead of expanding scope silently.

**Hard stops (halt execution and ask the user):**
1. Irreversible or destructive operation.
2. Security-sensitive action or credential exposure.
3. External side effect (pushing or merging to a shared remote, publishing).
4. Spec/plan contradiction where every path forward is a blind guess.
5. Integration choice at Step 4 below.

## Step 4: Integrate & Finish

- **Serialized merges:** Merge completed task branches one at a time (`git merge --no-ff`) to avoid `.git/index.lock` contention; spawn a conflict-resolver subagent *only* if git reports a conflict.
- **Green suite first:** Run **`daredevil`** Verify Mode on the integrated result before presenting the integration stop menu:
  1. Merge locally to `<base-branch>` and clean up worktrees.
  2. Push and open a PR (using **`daredevil`** PR Mode).
  3. Keep branch as-is.
- **Final report:** Include exhaustive lists of `Rulings made`, `Deferred minors`, and `Fog` items.
