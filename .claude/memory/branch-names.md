---
name: branch-names
description: Ticket branches are named with the bare ticket key (ABC-123), no descriptor suffix
metadata:
  type: feedback
---
Name a ticket branch with the bare ticket key: `ABC-123`, not `ABC-123-fix-buy-button`.

**Why:** Patrick always uses this convention; a descriptor suffix makes him rename the branch.

**How to apply:** when starting ticket work, `git switch -c {KEY}` from an up-to-date default branch. Other people's branches keep their names ([[conflict-resolution-on-others-branches]]). Related: [[commits]], [[avoid-worktrees]].
