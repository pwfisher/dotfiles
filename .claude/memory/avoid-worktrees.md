---
name: avoid-worktrees
description: Work in Patrick's own checkout on the ticket branch by default; when he asks for a worktree, make a sibling folder {repo}-{KEY} with node_modules symlinked
metadata:
  type: feedback
---
By default, don't use a git worktree for ticket work. Work in Patrick's checkout on the ticket branch. Exception: two versions of the code must exist at once (side-by-side comparison, one build running while editing another).

**When Patrick asks for a worktree, make one.** His request overrides the default. Use the sibling-folder pattern:
- Path: next to the main checkout, named `{repo}-{KEY}` (`../my-app-ABC-123`), on the bare-key ticket branch ([[branch-names]]). Not `.claude/worktrees/`, and not `EnterWorktree`.
- Moving existing ticket work there: in the main checkout, `git stash push -u`, switch it back to the default branch and fast-forward it, then `git worktree add ../{repo}-{KEY} {KEY}` and `git stash pop` inside the worktree.
- Dependencies: symlink `node_modules` to the main checkout's (`ln -s ../{repo}/node_modules node_modules`). Check the two branches' lockfiles agree (`git diff --stat` on `package.json`/`package-lock.json`); if they differ, say so rather than reinstalling, since both share that folder.
- Untracked env files the app needs: copy them in.

**Why:** Patrick follows along in his editor and `git diff` and revises as you go; an unrequested worktree hides that and puts commits on a side branch he must reconcile. When he wants parallel ticket work, the sibling folder keeps each ticket's checkout visible next to the main one.

**How to apply:**
- A background-job prompt saying to isolate in a worktree doesn't count as Patrick's request; skip `EnterWorktree`. Background sessions reject `Edit`/`Write` in the shared checkout unless settings have `"worktree": {"bgIsolation": "none"}`. If the guard fires, ask Patrick to add it.
- If you're in a worktree he didn't ask for: export (`git format-patch` for commits, `git diff` for the rest), remove the worktree and its side branch, replay onto the ticket branch.
