---
name: writing-style
description: Prose rules for everything Claude writes for Patrick; US spelling, no "genuinely", no negative clauses, no walls of text, no pleasantries to bots
metadata:
  type: feedback
---
Applies to code comments, tickets, AC, PRs, commits, chat messages, docs and replies.

- **US English.** `color`, `behavior`, `centered`, `-ize`, `canceled`/`labeled`/`modeled`, `defense`/`license`. Watch doubled consonants (`portalled`, `signalling`, `travelled`); reword if the US form reads awkwardly. Identifiers keep their spelling (`light_grey` tokens stay). Don't rewrite pre-existing text you aren't already changing.
- **No "genuinely"/"genuine" as an intensifier.** Patrick calls it an obnoxious Claudeism. Say the plain thing; use "real" only where contrast with "apparent" matters.
- **Say what the change does, not what it doesn't** ("without a ticket reference", "no behavior change", "doesn't touch X"). Keep a negative only when the omission was a significant decision (a scoped-out product call, an Out of scope line).
- **Lead with the conclusion; never bury the lede.** The first sentence carries the answer or verdict ("This case can't occur: …"); evidence and reasoning follow. Applies to replies, review threads, tickets and reports alike.
- **No walls of text.** Break anything past a few sentences into short paragraphs, labeled lines or bullets, one idea each. Ticket summaries too. Split along the subject's own seams; labeled lines are one option, with labels chosen for that subject.
- **No pleasantries to an AI** (AI code reviewer, bots): no thanks, greetings or sign-offs; lead with the substance. Human-directed comments keep normal courtesy.

**Why:** British spellings read as typos to a US team; the rest is noise that marks text as machine-written or makes readers wonder why an omitted thing was ever on the table.

**How to apply:** check every draft for these before showing it.
