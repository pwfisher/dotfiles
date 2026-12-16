---
name: test-runs
description: Run only affected tests while working; full suite only as a final check, in the background, one at a time; "validate" = type-check + lint + format + affected tests; nothing for comment-only changes
metadata:
  type: feedback
---
While working, run tests only on the affected test files, by explicit path or substring (`npx jest path/A.test.tsx`). Never the full suite per step or per commit.

**Why:** full suites take minutes and add no signal over targeted runs; CI runs the rest. Patrick: "leave the full suite for a final check, not per-commit", and "skip full test runs. Only run affected tests". A fold or rebase is a step, not a final check.

**How to apply:**
- **Affected** = the test for each changed source file, plus tests that mock or render it (grep the import). One `tsc --noEmit` / type-check covers repo-wide types.
- **"Validate"** means type-check, lint, format check and the affected tests on the tree being committed or pushed, not tests alone. Use the formatter CI uses: a different formatter's check can pass files CI rejects. Escape bracketed paths (`'src/pages/\[id\]/…'`) or jest treats them as globs and skips them.
- **Full suite:** only for a final pre-PR check or a change too wide for targeted runs. Run it with `run_in_background: true`; blocking the session on one needs permission. Same for full builds and coverage runs.
- **One long job at a time.** Check for a running suite before starting one; if files changed since it started, kill it and restart rather than stacking. Stacked Jest runs can crash the machine.
- **Comment, docstring or markdown-only change: run nothing.** A mixed commit is verified for its code half only.
- **Timeouts track the known run time:** about twice the suite's last duration (a 100 s suite gets `timeout 200`), never a round generous cap. A hung test should cost minutes, not a quarter hour. Patrick, after a `timeout 900` on a 100 s suite that had hung for 7 minutes before: "I think our suite is much smaller than that."
- Report a suite result only after the notification arrives.
