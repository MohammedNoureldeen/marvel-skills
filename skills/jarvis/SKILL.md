---
name: jarvis
description: "Use when handing off a session to a fresh thread/model/colleague (handoff) or auditing a finished session to improve the agent environment, checks, and standards (retro)."
---

# J.A.R.V.I.S. — Session Handoff & Environment Retro

Preserve high-signal state across context boundaries without token bloat — and turn session friction into permanent environment upgrades.

## Pick Mode

- **Handoff Mode:** Compact the current session so a fresh agent/model can pick up immediately.
- **Retro Mode:** Audit a completed session to fix the *environment* (automated checks, standards, navigation, tooling), not just the code.

---

## Handoff Mode

Write a compact, portable markdown handoff (to the user-specified path, or OS temp dir `%TEMP%` / `$TMPDIR` if none specified, or inline if requested).

### Rules
1. **Timestamp & Staleness Guard:** Start with the exact ISO date/time and a 1-line warning that repo/git/issue state may have moved on — verify before acting.
2. **Pointers, Not Duplication:** Reference specs, plans, diffs, commits, and files by path/SHA/URL instead of pasting their contents.
3. **Redact Secrets:** Replace any tokens, keys, passwords, or PII with `<REDACTED>`.
4. **Tailor to Next Objective:** If the user stated what the next session is for, optimize every section for that goal.

### Fixed Handoff Contract
```markdown
# Handoff — <Topic> (<YYYY-MM-DD HH:MM TZ>)
> State snapshot as of timestamp above. Verify git status, branches, and test output before acting.

- **Current State:** <1–3 lines + branch/commit/test status>
- **Locked Decisions:** <bulleted>
- **Rejected Paths & Dead Ends:** <what failed or was ruled out, so the next agent doesn't repeat it>
- **Key Pointers:** <file paths, specs, ledgers, PRs>
- **Next Step:** <concrete first action>
- **Suggested Marvel Skills:** <e.g., `banner`, `stark`, `daredevil`>
```

---

## Retro Mode (Upgrade the Environment)

Review the session (current thread or specified log) and output **severity-ranked environment improvements** across these levers:

1. **Automated Checks (Highest Leverage):** Did the agent make a mechanical mistake (banned API, formatting, missing type, import rule, un-run test)? Propose a deterministic check (linter rule, typecheck, pre-commit hook, CI check). Check existing `package.json`/CI scripts first so unwired checks are wired, not reinvented.
2. **Coding Standards (Judgement Calls Only):** Reserve `CODING_STANDARDS.md` (read during **`daredevil`** review, not every implementation turn) for genuine judgement calls that tooling cannot enforce.
3. **Navigation Pointers:** Where did the agent burn turns hunting for files or hidden dependencies? Add a 1-line pointer in `AGENTS.md` / `CLAUDE.md`.
4. **Steering Bloat & No-Ops:** Flag rules in `AGENTS.md` / skills that didn't change behavior or belong in review standards instead of always-loaded context.
5. **Tool & Information Economy:** Flag expensive/noisy tool calls or missing read-only observability (logs, test timeouts, fixtures).

Keep `AGENTS.md` / `CLAUDE.md` tiny (navigation pointers only); push review rules to `CODING_STANDARDS.md` and mechanical rules to deterministic checks.
