---
name: acceptance-criteria
description: AC are QA instructions; Setup subsection first, observable behaviors only; verify reachability with a skeptical pass before READY
metadata:
  type: feedback
---
Acceptance Criteria are instructions for QA, not developers. Every criterion is a reproducible behavior observable from the product surface. Code-level statements ("the hook is removed") belong in Context / Scope of Work / Tests.

**Why:** QA tests from the AC; code statements are noise to them, and criteria that can't be reached or judged the same way by two testers fail at QA time.

**How to apply:**
- Start the `## Acceptance Criteria` section with a `### Setup` subsection: login/role, flags, which data, tools, how to reach the start state.
- Each criterion: a reproduction step plus what appears on screen. Name query params, data types and on-screen text, not code symbols. Refactors get behavior-focused AC for the unchanged behavior in each mode.
- Prefer a feature-flag URL override (where the app supports one) over asking QA to flip flags; list every flag a criterion needs, with a setup route you have verified.
- AC cover only what can be true when QA verifies, which is before production. Post-release steps (archiving feature flags, which waits for production plus a period with no evaluations) stay in Scope of Work, never in AC, not even marked Not QA-testable.

**Before calling AC READY**, run a separate skeptical-QA pass (ideally a fresh subagent), not a self-grade, against [[our-standards]]. Check each criterion is:
- **Observable where QA looks:** check in code that the surface shows the item in that state (filters, live-only lists, row caps).
- **Unambiguous:** two testers given only the ticket reach the same pass/fail.
- **Reachable:** every precondition has a concrete creation path, or says "confirm path"; time-dependent states say how to get them.
- **Exact:** quote expected strings; no "unchanged"/"as before" without the observable result; no negatives over open-ended lists.
- **Consistent** with the other criteria and the Context, and **correct** against the branch's code. Verify claims in Context; don't assume them.
- Not QA-testable items stay in place (never reorder) with: "**Not QA-testable:** {what}. Verified by {code review | unit tests | the developer}. QA: no test needed; record as verified by {verifier}."
