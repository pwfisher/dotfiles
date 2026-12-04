---
name: avoid-indirection
description: No needless indirection; same name across state → prop → arg, derive instead of storing summary state, inline single-use types
metadata:
  type: feedback
---
- **One name across layers.** A value keeps the same name as state, prop, parameter and every forwarding hop (not `stateLoadTrigger` → `triggerStateLoad`). Rename only where the meaning changes.
- **Derive, don't store.** Keep context/props/state in the shape of the API types and derive on demand. Don't add fields or summarizing enums computable from data in hand (e.g. a `quoteStatus` enum from `isLoading` + `selectedQuote`; expose `selectedQuote` instead). DRY derived logic with a pure helper, not a second value to keep in sync.
- **Inline single-use types.** Don't declare a named `Props`/`XOptions`/`XArgs` type referenced once; write `({ a, b }: { a: string; b: number }) => …`. Name it only when reused, exported or large and shared.

**Why:** every rename, derived field and one-use type is a jump the reader makes for nothing, and stored derived state drifts from its source.
