---
paths:
  - "**/*.{test,spec}.{ts,tsx,js,jsx}"
---
No unit tests that assert CSS styles (`toHaveStyleRule` on colors, heights, radii, transitions, focus rings). Test styles only when they are functional: whether something is visible, hidden, clickable or disabled.

**Why:** Patrick rejected a proposed button style test during a regression review: "This is too much." Visual styling is verified by screenshots and review, not jest.

**How to apply:** when listing missing tests (self-review, regression audits), leave pure-style rows out or mark them "verified by screenshots". Don't propose `toHaveStyleRule` tests for appearance.
