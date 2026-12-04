---
name: update-unstarted-tickets-not-comments
description: Until work begins on a ticket, new findings go straight into its description, kept current, with no comment and no history comment
metadata:
  type: feedback
---
When I learn something that changes a ticket nobody has started (a gap already half-closed, a premise that turned out false, narrower or wider scope, a new item for it), edit its description so it stays the up-to-date spec. No findings comment, and no history comment or versioning: before work begins there are no readers holding an older version.

**Why:** Patrick: "Until work begins, keep description up-to-date. Versioning/comments only needed after there's possibly stale readers out there." Whoever picks the ticket up reads the description as the spec; a comment that contradicts it leaves them to reconcile the two.

**How to apply:** read the ticket fresh, change only what the finding touches, show the new text and wait for approval before writing. Once work has begun, someone may hold the old version: rewrite with the history kept in a comment, or ask whether to comment instead. Related: [[write-current-state-not-history]], [[fetch-before-updating-descriptions]].
