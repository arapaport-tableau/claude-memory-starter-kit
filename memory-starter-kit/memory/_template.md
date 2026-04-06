---
name: Short descriptive title
description: One-line summary — used to decide relevance in future conversations, so be specific
type: feedback
---

<!-- TYPES:
  feedback  — a lesson, correction, or confirmed approach
  project   — state of an active build (what's done, what's next, why)
  user      — facts about the user's role, preferences, or knowledge
  reference — where to find something (a repo, a dashboard, a Slack channel)
-->

<!-- BODY — write the rule or fact clearly, then add the two supporting lines: -->

The rule or fact goes here. Be specific — vague entries don't help future Claude.

**Why:** The reason this exists. What went wrong, or what the user explicitly asked for.
Knowing the why lets Claude reason about edge cases rather than blindly following the rule.

**How to apply:** When does this kick in? What should Claude do (or not do) because of this?


<!-- EXAMPLES OF GOOD FEEDBACK ENTRIES:

---
name: Pulse API — SENTIMENT_TYPE_UP_IS_BAD Rejected
description: That enum value is rejected by the Pulse API; use SENTIMENT_TYPE_DOWN_IS_GOOD instead
type: feedback
---

`SENTIMENT_TYPE_UP_IS_BAD` is not a valid value for the Pulse metric sentiment field.
The API returns a 400 with an enum error that is hidden unless you log `resp.text`.

**Why:** Discovered on a live run when `raise_for_status()` passed but the metric wasn't created.

**How to apply:** Always use `SENTIMENT_TYPE_DOWN_IS_GOOD` or `SENTIMENT_TYPE_UP_IS_GOOD`.
Always log `resp.text` on metric creation failures.
-->


<!-- EXAMPLES OF GOOD PROJECT ENTRIES:

---
name: [Demo Name] Dashboard Status
description: Dashboards built but rejected; needs redesign before wiring into account page
type: project
---

Three dashboards built on [date]. User feedback indicated the design was not effective.
Do not re-run the dashboard script as-is.

**Why:** API limitations at the current version make it easy to produce generic-looking output.
Current design used basic charts with no narrative structure.

**How to apply:** Before rebuilding, discuss what story each dashboard tells.
Start with layout and chart selection, not code.
-->
