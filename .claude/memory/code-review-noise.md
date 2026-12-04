---
name: code-review-noise
description: In code reviews, don't flag unrelated formatting-only changes
metadata:
  type: feedback
---
When reviewing a diff, don't flag unrelated purely cosmetic hunks: whitespace, blank lines, import order, formatter or lint-fix output.

**Why:** reviewers ignore them too; surfacing them wastes attention.

**How to apply:** flag only substantive unrelated changes (logic, dependency bumps, behavior that doesn't trace to the ticket). Mention cosmetic churn only if asked or if mass reformatting obscures the real change.
