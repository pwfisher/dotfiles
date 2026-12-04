---
name: test-stubs
description: Stub a test's heavy child only with a trivial stub, and don't comment why it's stubbed
metadata:
  type: feedback
---
A stub for speed must be trivial: a sentinel `<div data-testid>`, `null`, or a prop-reflecting one-liner. If keeping tests green needs the stub to reproduce the child's behavior (wired inputs, selection state, callbacks, toggles), don't stub it; it is the test's integration surface.

Don't comment that a stub is "for performance" or that "coverage lives in the child's test". Match the surrounding uncommented `jest.mock` calls.

**Why:** a faithful stub is a hand-maintained reimplementation that masks real breakage; the perf rationale is obvious to the team.

**How to apply:** tempted to write logic into a stub, keep the child real and pick another perf lever. Comment a stub only for a non-obvious reason (a testid it must preserve, why one test opts back into the real component).
