---
name: ticket-working-docs-location
description: Per-ticket working docs go in {workspace}/tickets/{KEY}-{descriptor}.md, not memory; tickets attach files, never cite local paths
metadata:
  type: feedback
---
Notes, plans, breakdowns and decision records for one ticket or epic go in `{workspace}/tickets/{KEY}-{descriptor}.md` (or an epic folder like `{workspace}/tickets/{EPIC}/`), where `{workspace}` is the folder that holds the org's repos. Not in memory.

**Why:** memory is for what shapes work across many sessions. A ticket's decisions aren't global, mostly duplicate the ticket, and carry `file:line` references that rot; a memory gets silently trusted, a doc gets read with fresh eyes.

**How to apply:**
- Write substantial per-ticket material to that path and mention it. Record decisions, rejected approaches and open items there as they happen, not at the end: compaction can come at any time and flattens them. Date any `file:line` claims and tell the reader to re-verify.
- **Never put a local path in a ticket.** It is unreadable to everyone but Patrick and breaks when the file moves. Attach the file and name the attachment, or link a published artifact (preferred where one exists).
