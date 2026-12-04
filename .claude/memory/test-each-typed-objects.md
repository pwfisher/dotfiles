---
name: test-each-typed-objects
description: Jest it.each tables use typed object rows (it.each<{ … }>) with $name titles, not positional tuples
metadata:
  type: feedback
---

Write Jest `it.each` / `describe.each` tables as typed object rows: `it.each<{ activePhase: PurchasingPhase; flag: 'on' | 'off'; saleKind: SaleKind }>([{ … }, …])('during a $activePhase phase …', ({ activePhase, flag, saleKind }) => …)`. Not positional tuples with `as const` and `%s`.

**Why:** Patrick prefers the clarity of named fields, at the cost of some verbosity.

**How to apply:** new tables, and tables you touch. Related: [[typescript-style]], [[test-stubs]].
