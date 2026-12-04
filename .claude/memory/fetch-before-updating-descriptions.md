---
name: fetch-before-updating-descriptions
description: Fetch the current PR/ticket description before updating it; a blind overwrite reverts human edits like checklist ticks
metadata:
  type: feedback
---
Before updating a PR/MR or ticket description, fetch the current remote body and apply your change as a delta to it. Never post a body rebuilt from your own earlier draft.

**Why:** GitHub and GitLab store checklist state inside the description, so a stale body un-ticks every box Patrick checked. Same for any field a human may have edited since.

**How to apply:** read the PR or ticket → edit the returned text → update. Preserve `- [x]` exactly. If the fetched body differs from what you last wrote, someone edited it: reconcile and say so. Related: [[respect-user-edits-in-drafts]].
