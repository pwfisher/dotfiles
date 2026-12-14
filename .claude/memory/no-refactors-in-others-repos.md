---
name: no-refactors-in-others-repos
description: In a repo another person or team owns, propose no refactor or cleanup follow-ups; the change ships at the smallest scope that works
metadata:
  type: feedback
---
In code or a skill another person or team owns, don't propose refactor or cleanup follow-ups (renames, shared helpers, consolidating checks), even when a review suggests them, and don't add behavior the original lacked. Make the change the ticket needs, or the minimum a migration forces, and stop there; suggest the rest to the owner.

**Why:** Patrick doesn't deeply refactor code his team doesn't own; that's the owner's call and the owner's backlog.

**How to apply:**
- When an AI or self-review raises a structural cleanup in someone else's repo, note it in one line as optional and not ours, and draft no ticket.
- A real correctness bug still gets reported, but ask before drafting a ticket for an edge case nobody expects to happen.

Related: [[approval-boundaries]], [[perhaps-means-evaluate]].
