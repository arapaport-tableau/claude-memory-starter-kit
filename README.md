# Claude Code Memory Starter Kit
### For Tableau Solutions Engineers using Claude Code

This kit gives Claude Code a persistent memory system — so it remembers what you've built, what failed, how you like to work, and carries that knowledge across every future session.

---

## Install — One Command

**Mac** — run this in the VS Code terminal inside your project folder:
```bash
curl -fsSL https://raw.githubusercontent.com/arapaport-tableau/claude-memory-starter-kit/main/install-memory.sh | bash
```

**Windows** — run this in the VS Code terminal inside your project folder:
```powershell
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/arapaport-tableau/claude-memory-starter-kit/main/install-memory.ps1" -OutFile "install-memory.ps1"; .\install-memory.ps1
```

Then open Claude Code and type `/setup-memory`. Answer 2 questions — Claude handles the rest.

---

## What's in This Kit

```
memory-starter-kit/
├── README.md              ← setup instructions
├── CLAUDE.md              ← project instructions for Claude
├── .gitignore             ← protects credentials from being committed
└── memory/
    ├── MEMORY.md          ← the memory index (auto-loaded every session)
    └── _template.md       ← template for new memory entries

.claude/commands/
└── setup-memory.md        ← the /setup-memory skill

install-memory.sh          ← Mac installer
install-memory.ps1         ← Windows installer
```

---

## What It Does

- Tracks ✅ Deployed / ⏳ Remaining status for every demo build across sessions
- Remembers your preferences so you never re-explain them
- Stores API bugs and their fixes — Claude applies them automatically next time
- Keeps a running log of what failed, what worked, and why

---

## The One Habit That Makes It Work

At the end of any session where something was built or deployed, ask:

> *"Have you updated memory with everything we did today?"*

---

## Learn More

See `memory-starter-kit/claude_memory_guide.md` for a full explanation of how the system works, why it was built, and the lessons learned from a real demo build.

---

*Tableau Solutions Engineering · April 2026*
