---
name: write-current-state-not-history
description: Tickets, memories, skills and config state current facts; rewrite in place instead of appending corrections or history
metadata:
  type: feedback
---
Tickets and configuration (memories, skills, README/AGENTS guidance) state what is true now. When understanding changes, rewrite the text in place. No appended dated corrections, no "verified <date>", no "used to", no "originally scoped as…", no "moved from X to Y on date".

**Why:** a reader skims the top and acts on it. Corrections appended below a stale body were the main source of defects in a large epic review. History lengthens the text, buries the fact, and git or the ticket history already records it.

**How to apply:**
- Replace a changed fact; delete a fact that is gone rather than narrating it.
- Keep provenance only when it is the fact (a URL, project ID, source doc). "Who told me" and "when I checked" are not.
- Tickets: a still-significant historical note gets one line ("superseded by X"); anything longer goes in a ticket comment. Epic descriptions need this most.
