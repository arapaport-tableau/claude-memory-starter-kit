You are setting up a persistent memory system for Claude Code in the user's project. This system lets Claude remember build progress, API quirks, lessons learned, and user preferences across sessions — so nothing has to be re-explained from scratch.

When this skill is invoked, follow the steps below exactly. Do not skip steps or reorder them.

---

## WHAT YOU ARE SETTING UP

A two-tier memory system:

1. **MEMORY.md** — an index file automatically loaded at the start of every session. Contains the user's preferences, standing rules, active build status, and pointers to detail files.
2. **Sub-files** — individual markdown files covering specific topics in depth (API quirks, lessons learned, project state). Written and read on demand.

The memory folder lives at:
```
~/.claude/projects/[encoded-project-path]/memory/
```

Claude Code automatically loads any `MEMORY.md` it finds there.

---

## STEP 1 — Ask three quick questions

Say exactly this to the user:

> I'll have your memory system running in about a minute. Two quick questions:
>
> 1. Your name (for the memory file header)
> 2. How do you like to work? These are the kinds of things worth setting now — or just say "use the defaults" and I'll apply sensible ones:
>
>    - **Communication style** — e.g., "always plain English, no jargon" / "keep responses concise"
>    - **Confirmation behavior** — e.g., "show me the plan before writing any code" / "just build it"
>    - **Script execution** — e.g., "run scripts immediately after writing" / "always ask before running"
>    - **When things go wrong** — e.g., "explain what happened before trying to fix it"
>    - **Questions** — e.g., "ask one question at a time, never a list"
>    - **File naming** — e.g., "use descriptive snake_case for all script names"

Wait for their answers before proceeding.

---

## STEP 2 — Create the memory directory

Run this bash command to determine the correct path and create the folder:

```bash
echo ~/.claude/projects/$(pwd | sed 's|/|-|g' | sed 's|^-||')/memory
mkdir -p ~/.claude/projects/$(pwd | sed 's|/|-|g' | sed 's|^-||')/memory
```

Capture the printed path — you will write files there in Step 3.

---

## STEP 3 — Write MEMORY.md

Write a `MEMORY.md` file to the memory directory. Populate it with the user's answers from Step 1. Use this exact structure:

```markdown
# Claude Memory — [Their Name]

## About Me
- Name: [Their Name]
- Role: Tableau Solutions Engineer

## My Preferences
[If they said "use the defaults", write these:]
- Plain English only — no jargon
- Single confirmation checkpoint before writing code — show the plan, get approval, then build
- Run scripts immediately after writing — no extra permission needed
- Script names: descriptive snake_case (e.g., `cumulus_deposit_demo.py`)

[If they gave custom preferences, write those instead.]

## Naming Convention
- Group/project: `Pulse Demo | FINS | {Use Case} | {YYYY-MM-DD HH:MM:SS}`
- Timestamp: `datetime.now().strftime("%Y-%m-%d %H:%M:%S")`

---

## Active Demo Builds

<!-- Claude will add a Build Status block here for each demo you build. -->

---

## Feedback Notes

<!-- Claude will add entries here as lessons are learned. -->

---

## API and Integration Patterns

<!-- Claude will add confirmed API behaviors here as they're discovered. -->
```

---

## STEP 4 — Set up GitHub backup

The memory files live in `~/.claude/projects/[encoded-path]/memory/` — outside the repo. They must be copied into the repo so they are backed up and portable.

1. Check if a `memory/` folder already exists in the repo root. If not, copy the memory files in:
   ```bash
   cp -r ~/.claude/projects/$(pwd | sed 's|/|-|g' | sed 's|^-||')/memory ./memory
   ```

2. Add `memory/` to `.gitignore` exclusions if needed — it should NOT be ignored.

3. Confirm the GitHub remote exists (`git remote -v`). If not, ask the user for the repo URL and add it.

---

## STEP 5 — Commit and push

Stage and push the initial memory files:

```bash
git add memory/
git commit -m "Add Claude memory system — initial setup"
git push
```

---

## STEP 6 — Confirm and orient the user

Say exactly this:

> Your memory system is live. Here's how it works:
>
> - I'll read MEMORY.md at the start of every session — your preferences apply automatically
> - When we build a demo, I'll create a ✅ Deployed / ⏳ Remaining checklist and update it after every step
> - When something unexpected happens with an API or deployment, I'll write a lesson to memory so it doesn't happen twice
>
> **End-of-session habit:** After any session where we built or deployed something, I will automatically:
> 1. Update the memory files with everything learned
> 2. Sync the `memory/` folder into the repo (`cp -r ~/.claude/projects/.../memory ./memory`)
> 3. Commit and push to GitHub
>
> You don't need to ask — this happens every session. The repo is the backup. If you ever switch machines or share this setup with another SE, the full memory comes with it.
>
> Ready to build something?
