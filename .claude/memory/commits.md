---
name: commits
description: One-line commit subjects, one commit per logical change, "commit staged" means commit the index as-is, and "WIP" commits are local-only stashes never pushed
metadata:
  type: feedback
---
**Messages:** one imperative subject line. Refactors, moves, extractions, single-file changes, formatting, tests and bug fixes get no body. Add a body only for real complexity (several subsystems, surprising decisions), hard-wrapped at 72 (write to a file and `git commit -F`; `-m` doesn't wrap). No semver or ticket-key prefix on commits unless the repo's convention asks for one.

**Granularity:** split a ticket into separate commits, one per logical change; one commit for a whole ticket is wrong unless it is tiny. Plan seams first: a shared type/helper, a component with its test, the wiring that turns it on, locale strings, an unrelated fix (always its own). Commit each unit once verified; each commit builds and passes on its own.

**"Commit staged changes":** commit the index exactly as it is. No `git add`, no re-staging, not even to fix a problem. If the staged set is broken, stop, quote the problem, let Patrick decide.

**Why:** bodies on small commits are noise; small commits are easier to review and revert and get squashed on merge anyway; the staged set is a deliberate selection.

**"WIP" commits:** a local-only, more durable stash. Commit everything with the subject `WIP` (`git add -A`, `--no-verify`), never push it, and undo with `git reset HEAD~1` before committing the real, split commits. If a branch's tip is `WIP`, it must not be pushed.

**While Patrick reviews a branch:** commit each fix he asks for, and don't ask about pushing; he pushes once his review is done. A reply ends at the commit.

Committing at all needs an instruction: [[approval-boundaries]]. Validate with [[test-runs]].
