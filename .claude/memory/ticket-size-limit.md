---
name: ticket-size-limit
description: Split 8-point tickets; 8 is too large to review and QA well
metadata:
  type: feedback
---
Don't propose 8-point stories. Find a seam and split, even when the halves are sequential.

**Why:** estimates go wrong inside big tickets, and a large diff and long AC list get worse scrutiny than two small ones.

**How to apply:** each half must be independently shippable and QA-able. Prefer behavioral seams (viewport-driven vs user-driven + persistence) over layer seams ("state" vs "UI"), which usually can't be QA'd alone. Put any component with no in-repo precedent in the smaller ticket.
