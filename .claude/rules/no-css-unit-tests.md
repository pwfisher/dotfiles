---
paths:
  - "**/*.{test,spec}.{ts,tsx,js,jsx}"
---
No unit tests that assert CSS styles (`toHaveStyleRule` on colors, heights, radii, transitions, focus rings). Test styles only when they are functional: whether something is visible, hidden, clickable or disabled.

**Why:** visual styling is verified by screenshots and review, not jest. Patrick, on a button style test: "This is too much."

**How to apply:** when listing missing tests (self-review, regression audits), leave pure-style rows out or mark them "verified by screenshots". Don't propose `toHaveStyleRule` tests for appearance.
