---
name: redesign-feature-preservation
description: When redesigning a UI, keep every piece of information from the old version unless dropping it is an explicit, recorded decision
metadata:
  type: feedback
---
When redesigning a page or component, audit old vs new and keep every field the old version showed. Drop one only when the loss is explicit and intentional, and record it.

**Why:** silent drops surface late: on one page redesign, a cost breakdown accepted as a drop during a parity audit was later reclassified a launch blocker.

**How to apply:** do a field-by-field old→new content diff before calling a redesign done, and list any intended drops in the ticket for product to confirm.
