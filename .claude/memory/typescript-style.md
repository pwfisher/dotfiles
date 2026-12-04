---
name: typescript-style
description: TS/JS hard rules; no `as unknown as`, no loose equality, named exports over default, time comparisons read in time order
metadata:
  type: feedback
---
- **Never `as unknown as X`**, tests included. Build properly typed values: spread a real typed fixture (`satisfies MyType`) and override fields typed against the real types. A single `as X` is tolerable.
- **Never `!=` or `==`.** Use `!==`/`===`, or a truthy/`!!` check when that's the intent (`showSpaces && !!count`; `!!x` also stops JSX rendering a stray `0`). Fix loose equality you carry over when porting.
- **Named exports, not `export default`.** Importers must use the same identifier (or a visible `import { Foo as Bar }`), which keeps symbols greppable. Apply to new code and exports you touch; no sweeping conversions. When converting a module, drop `__esModule: true` from its jest mocks.
- **Order comparisons as a timeline**, TS and JS alike: earlier on the left, using `<`/`<=` (`Date.now() < endTime`, `startTime <= now`), not `endTime > Date.now()`. Patrick asked for this for readability.

**Why:** double casts hide shape mismatches; loose equality is a hard rule from Patrick; default exports destroy traceability.
