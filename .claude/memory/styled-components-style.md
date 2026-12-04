---
name: styled-components-style
description: styled-components conventions; (o) => o.$x interpolations, gap over child margins
metadata:
  type: feedback
---
- **One-line prop interpolations take a single object param:** `${(o) => (o.$flush ? '0' : '1rem')}`, not `({ $flush }) => …`. Also for several props. Only on lines you write or touch.
- **Spacing between siblings: flex/grid `gap` on the container**, not child margins or per-item padding wrappers.
- **Design tokens over alias layers:** use the design system's canonical tokens, not an intermediate alias.

**Why:** less repetition; `gap` isn't order- or sibling-dependent (no trailing margins, no collapse, no first/last special cases); canonical tokens have no alias hop.

Related: [[sort-lists-and-properties]].
