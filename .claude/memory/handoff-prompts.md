---
name: handoff-prompts
description: Don't write handoff prompts that restate a ticket; keep tickets self-contained and reusable know-how in memory, so "let's work on ABC-123" is enough
metadata:
  type: feedback
---
When Patrick starts a ticket in a fresh session, "let's work on ABC-123" is the whole prompt. A handoff prompt that restates the ticket, or standing rules already in CLAUDE.md and memory, adds nothing.

**Why:** Patrick, on a handoff prompt: "your prompt doesn't seem any better than my typical 'let's work on [KEY]'".

**How to apply:** if a new agent would lack something, fix it at the source: update the ticket (current state), save reusable know-how to memory, or put project conventions in the project's tracking doc. Offer a handoff prompt only for something that has no such home, and keep it to that.

**Running a handoff skill:** before proposing an item, check whether the ticket's links (blockers, the tickets it blocks, related tickets), the code or a linked ticket's text already holds it. If so, drop it. When nothing is left, say so and write nothing. Patrick, on a handoff that proposed several notes all findable through links: "I don't think your suggestions add value".
