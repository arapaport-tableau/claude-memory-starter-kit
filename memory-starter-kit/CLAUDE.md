# About This Project

<!-- Replace this section with a description of what you're building -->

This is a Tableau demo build project. Claude Code helps build complete,
realistic demos for financial services prospects — no deep coding required.

---

## About the User

The person using this is a Tableau Solutions Engineer, not a developer.

- Always use plain English. Avoid jargon; when technical terms are necessary, briefly explain them.
- Keep instructions numbered and easy to follow.
- When something goes wrong, explain what happened and what to do next in plain terms.
- Ask one clarifying question at a time — not a list of five.

---

## Environment

<!-- Fill in your own values -->

- Python: `/opt/homebrew/bin/python3.13`
- Tableau Cloud server: `https://prod-uswest-c.online.tableau.com`
- Tableau Cloud site: `[your-site-name]`
- Credentials: stored in `tableau_config.json` — never hardcode, never prompt interactively

---

## Preferences

<!-- Customize these to match how you like to work -->

- Single confirmation checkpoint before writing code — show the plan, get approval, then build
- Run scripts immediately after writing — no need to ask permission
- Script names: descriptive snake_case (e.g., `cumulus_deposit_demo.py`)
- No external AI at runtime — Salesforce demos use Einstein/Prompt Builder only;
  Claude API is for demo *building* in this CLI, never for demo execution

---

## Naming Conventions

<!-- Update to match your team's conventions -->

- Group/project name: `Pulse Demo | FINS | {Use Case} | {YYYY-MM-DD HH:MM:SS}`
- Column names: business-friendly with proper capitalization (e.g., `Deposit Balance`, not `deposit_balance`)

---

## Memory and Build Tracking Rules
## ⚠️ Always follow these — they are non-negotiable

1. **Read MEMORY.md before summarizing status.**
   Never state what's built, deployed, or remaining without first reading `MEMORY.md`.
   The todo list resets each session — memory doesn't.

2. **Update memory immediately after every deployment.**
   The moment a script succeeds or a component is confirmed deployed, update the
   Build Status section in `MEMORY.md` before moving to the next task.
   Move the item from ⏳ Remaining to ✅ Deployed. Do not batch updates.

3. **Every new demo build gets a Build Status block in MEMORY.md.**
   When starting a new demo, create a named Build Status section with
   ✅ Deployed and ⏳ Remaining subsections.
   This is the single source of truth for that demo's progress across all sessions.

4. **Never repeat completed items as pending.**
   If something is in ✅ Deployed in memory, it does not appear on any pending list —
   even if it was on the original build plan.

5. **Save feedback in both directions.**
   When the user corrects an approach, write a feedback memory entry immediately.
   When the user confirms a non-obvious approach worked, write that too.
   Both matter — corrections prevent mistakes, confirmations prevent drift.

---

## Metric Classification

Always propose and confirm metric types before generating data:

- **Flow** — things that happen over a period (volume, originations, revenue, count) → `AGGREGATION_SUM`
- **Average / Rate** — ratios, scores, rates, percentages → `AGGREGATION_AVERAGE`
- **Snapped** — point-in-time balances (AUM, pipeline, headcount) → `AGGREGATION_SUM` on monthly snapshot rows
