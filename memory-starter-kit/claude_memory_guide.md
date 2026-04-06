# How Claude Remembers Things — and How We Made It Reliable

*A practical guide for Tableau SEs using Claude Code*

---

## The Problem: Claude Forgets Everything Between Sessions

By default, Claude has no memory between conversations. Every time you start a new session, it starts completely fresh — no knowledge of what you built last week, what failed, what's already deployed, or how you like to work.

This creates real problems in long-running projects:

- Claude re-asks questions you've already answered
- It suggests things you've already tried and rejected
- It lists deployed components as if they still need to be built
- It repeats mistakes that were already corrected

For a demo build that spans weeks — with dozens of scripts, API calls, Salesforce deployments, and design decisions — this is a serious limitation.

---

## The Solution: A File-Based Memory System

A persistent memory system lives in a folder on your machine. Claude reads it at the start of every session and writes to it whenever something important happens.

Think of it like a project notebook that never gets lost.

### Where It Lives

```
~/.claude/projects/[your-project]/memory/
    ├── MEMORY.md          ← the index (always loaded)
    ├── feedback_*.md      ← lessons learned
    ├── project_*.md       ← project state and decisions
    └── user_*.md          ← your preferences
```

---

## Two-Tier Structure

### Tier 1 — MEMORY.md (Always Loaded)

This file is automatically loaded into every conversation before you type a single word. It contains:

- **Your preferences** — how you like to work (plain English, no jargon, run scripts immediately, etc.)
- **Standing rules** — things that are always true (credential patterns, naming conventions, API quirks)
- **Build status** — a ✅ Deployed / ⏳ Remaining checklist for every active demo
- **Pointers** — one-line summaries linking to sub-files for deeper context

It's kept deliberately short so the most important things are always in view.

### Tier 2 — Sub-files (Loaded on Demand)

Each sub-file covers one specific topic in full detail. Examples of what these typically capture:

| File | What It Captures |
|---|---|
| `feedback_pulse_api_quirks.md` | Enum values rejected by the Pulse API; how to surface hidden errors |
| `feedback_hyper_column_names.md` | Use `.name.unescaped` not `.name` when building Hyper schemas |
| `feedback_snapshot_metrics.md` | Monthly snapshot data needs LOD formula on calc fields |
| `feedback_no_external_ai.md` | Only Einstein/Prompt Builder in deployed demo code; Claude API is build-time only |
| `project_[demo_name]_status.md` | What's deployed, what's remaining, key decisions made |
| `feedback_dashboard_design.md` | What a rejected dashboard looked like; what to fix before rebuilding |

When a topic comes up in conversation, Claude reads the relevant sub-file to get the full picture — including *why* a rule exists, not just what it is.

---

## The Four Types of Memory

| Type | What It Stores | Example |
|---|---|---|
| **User** | Who you are, how you like to work | "Plain English only; run scripts immediately after writing" |
| **Feedback** | Corrections and confirmed approaches | "SENTIMENT_TYPE_UP_IS_BAD rejected — use SENTIMENT_TYPE_DOWN_IS_GOOD" |
| **Project** | Build state, decisions, what's deployed | "Cumulus: datasource published; Pulse metrics created; groups pending" |
| **Reference** | Where to find things | "Slack webhook URLs stored in config file (gitignored)" |

---

## The Rules That Make It Work

These are written into `CLAUDE.md` — the project instruction file Claude reads on every session:

1. **Read MEMORY.md before summarizing status.** Never state what's built or remaining without checking first.

2. **Update memory immediately after every deployment.** The moment a script succeeds, move the item from ⏳ Remaining to ✅ Deployed. Don't batch updates at the end of a session.

3. **Every new demo build gets a Build Status block.** When starting a new demo, create a named section with ✅ Deployed and ⏳ Remaining subsections. This is the single source of truth.

4. **Never list deployed items as pending.** If something is in ✅ Deployed, it does not appear on any pending list — even if it was on the original build plan.

---

## What Each Memory Entry Looks Like

Every sub-file follows a consistent structure:

```markdown
---
name: Descriptive title
description: One-line summary (used to decide relevance)
type: feedback / project / user / reference
---

The rule or fact itself.

**Why:** The reason this matters — usually a past failure or strong preference.

**How to apply:** When and where this guidance kicks in.
```

The **Why** is critical. It's what lets Claude reason about edge cases rather than blindly following a rule it doesn't understand.

---

## How It Keeps Claude Honest

**Before this system:** Claude would start fresh each session, re-ask what was already built, suggest things that had already failed, and treat a multi-week build as if it were day one.

**After this system:**

- Build status is the first thing Claude checks before saying anything about what's done or pending
- Every correction you make gets stored so it doesn't need to be made twice
- API behavior that's been confirmed (or broken) in your specific org is documented — Claude doesn't re-try things that are known to fail
- Your preferences are applied automatically without you needing to re-explain them

---

## What It Doesn't Do

A few honest limitations:

- **Memory can go stale.** If you deploy something manually in Salesforce without telling Claude, it won't know. The memory only reflects what Claude was part of.
- **It requires discipline.** The system only works if Claude updates memory immediately after deployments. If a session ends abruptly, an update might be missed. Always verify before starting a new session.
- **It's not a database.** It's markdown files. There's no query layer, no conflict detection, no versioning of individual entries.

---

## Pairing Memory with GitHub

Connecting the project to a private GitHub repo gives you two complementary audit trails:

| System | What It Tracks |
|---|---|
| **Memory files** | Decisions, lessons, preferences, build state — the *why* |
| **GitHub** | Code changes, deployment history, what changed and when — the *what* |

Together they give you a complete picture: GitHub shows you the code history, memory files show you the reasoning behind it.

Make sure any credential or config files (API keys, webhook URLs, PAT secrets) are in `.gitignore` before your first push. The starter kit's `.gitignore` covers the common ones automatically.

---

## Quick Start for Your Own Project

1. Copy the `memory-starter-kit/` folder into your project
2. Open Claude Code in your project and type `/setup-memory`
3. Answer 2 quick questions — Claude handles the rest
4. At the start of any new demo build, ask Claude to create a Build Status block in MEMORY.md
5. At the end of any session where something was deployed, ask: *"Have you updated memory with everything we did today?"*

That last habit is the most important one. It takes 30 seconds and prevents an hour of confusion next session.

---

*Tableau Solutions Engineering · April 2026*
