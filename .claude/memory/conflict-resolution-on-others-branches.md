---
name: conflict-resolution-on-others-branches
description: Before resolving conflicts on a teammate's PR branch, agree with Patrick on merge vs rebase and how the resolution is recorded and reviewed
metadata:
  type: feedback
---
When resolving conflicts on someone else's PR branch, agree on the mechanics with Patrick before committing or pushing:

- **Merge commit (main into their branch):** keeps their commits and records the resolution in the merge, but the commit's own diff shows all of main's changes since their branch point (once: hundreds of files, ~21,000 lines), which Patrick didn't expect. The PR's diff against main stays small.
- **Rebase onto main:** a small, clean branch, but the resolution disappears into their rewritten commits (no record of it), and it needs a force-push over their work.

**Why:** Claude once pushed a merge commit to a teammate's branch when Patrick expected "just the conflict-resolution diff". A rebase then lost the record of the resolution. Patrick kept the merge in the end.

**How to apply:** stage the resolution for review (git's conflicted output in the index, resolution unstaged, so `git diff` shows only the resolution). Then state which landing (merge or rebase), what the pushed commit's diff will look like, and whether it needs a force-push, and get a yes before pushing.
