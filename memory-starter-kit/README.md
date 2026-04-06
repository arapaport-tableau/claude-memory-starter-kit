# Claude Memory Starter Kit
### For Tableau Solutions Engineers using Claude Code

This kit gives you a hardened memory system for Claude Code in under 5 minutes.
Once set up, Claude will remember what you've built, what failed, how you like
to work — and carry that knowledge across every future session.

---

## What's in This Kit

```
memory-starter-kit/
├── README.md              ← you are here
├── CLAUDE.md              ← project instructions for Claude (copy to your project root)
├── .gitignore             ← protects credentials from being committed
└── memory/
    ├── MEMORY.md          ← the memory index (copy to your project)
    └── _template.md       ← template for writing new memory entries
```

---

## Setup (5 minutes)

### Step 1 — Copy the files into your project

Copy `CLAUDE.md`, `.gitignore`, and the `memory/` folder into your project root.
If you already have a `CLAUDE.md`, paste the **Memory and Build Tracking Rules**
section into it.

### Step 2 — Tell Claude where your memory lives

Claude Code automatically reads memory files stored at:
```
~/.claude/projects/[your-project-path]/memory/
```

Create that folder and copy `MEMORY.md` there:
```bash
# Run this from your project root (replace the path with your actual project path)
mkdir -p ~/.claude/projects/$(pwd | sed 's|/|-|g' | sed 's|^-||')/memory
cp memory/MEMORY.md ~/.claude/projects/$(pwd | sed 's|/|-|g' | sed 's|^-||')/memory/
```

Or just ask Claude: *"Set up the memory system for this project"* — it will handle it.

### Step 3 — Fill in your details

Open `MEMORY.md` and replace the placeholder sections with your own:
- Your name and role
- Your Tableau Cloud server and site
- Any preferences you have for how Claude works

### Step 4 — Start building

From here, Claude will:
- Read your memory at the start of every session
- Track what's deployed vs. remaining for each demo
- Store lessons learned so mistakes aren't repeated
- Update memory immediately after every deployment

---

## The One Habit That Makes It Work

At the end of any session where something was built or deployed, ask:

> *"Have you updated memory with everything we did today?"*

That single question prevents 90% of the "Claude forgot" problems.

---

## Going Further

### Connect a Private GitHub Repo (Recommended)

Pairing the memory system with Git gives you two complementary audit trails:

| System | What It Tracks |
|---|---|
| **Memory files** | Decisions, lessons, preferences, build state — the *why* |
| **GitHub** | Code changes, deployment history — the *what* |

To set it up:
1. Create a **new private repo** under your own GitHub account — do not use a shared team repo, as it will contain your credentials and org-specific scripts
2. From your project root: `git init && git remote add origin [your-repo-url]`
3. Make sure `.gitignore` is in place before your first push
4. Commit after every meaningful change with a clear message explaining *why*, not just *what*

### Customize for Your Work Style

- Edit `CLAUDE.md` to add your own standing rules, naming conventions, and preferences
- The more specific you are, the less you have to re-explain across sessions
- When Claude does something wrong, correct it out loud — it will write a feedback memory entry automatically so it doesn't happen again

### Learn More

See `claude_memory_guide.md` (included in this kit) for a full explanation of how the memory system works, why it was built, and the lessons learned from a real demo build.

---

*Tableau Solutions Engineering · April 2026*
