# Claude Memory — Demo Builder

## About Me
- Name: [Your Name]
- Role: Tableau Solutions Engineer
- Focus: [e.g., Financial Services, Retail, Healthcare]

## My Preferences
- Plain English only — no jargon
- Single confirmation checkpoint before writing code
- Run scripts immediately after writing — no extra permission needed
- Script names: descriptive snake_case (e.g., `cumulus_deposit_demo.py`)

## My Environment
- Tableau Cloud: `https://prod-uswest-c.online.tableau.com`
- Site: `[your-site-name]`
- Credentials: `tableau_config.json` (never hardcode)

## Naming Convention
- Group/project: `Pulse Demo | FINS | {Use Case} | {YYYY-MM-DD HH:MM:SS}`
- Timestamp: `datetime.now().strftime("%Y-%m-%d %H:%M:%S")`

---

## Active Demo Builds

<!-- Claude will add a Build Status block here for each demo you build.
     Example structure:

## [Demo Name] — Build Status

### ✅ Deployed
- Component 1
- Component 2

### ⏳ Remaining
- Component 3
- Component 4

### Notes
- Any important caveats or warnings
-->

---

## Feedback Notes

<!-- Claude will add entries here as lessons are learned.
     Each entry links to a sub-file with full details.
     Example:

- [Lesson Title](feedback_example.md) — one-line summary of the rule
-->

---

## API and Integration Patterns

<!-- Claude will add confirmed API behaviors here as they're discovered.
     Example:

- Pulse API: `SENTIMENT_TYPE_UP_IS_BAD` rejected — use `SENTIMENT_TYPE_DOWN_IS_GOOD`
- Hyper column names: use `.name.unescaped` not `.name`
-->
