---
name: self-review-before-human-review
description: Patrick reviews every PR's full diff himself before anyone else is asked to review it; never draft a review request or let a tool assign reviewers before that
metadata:
  type: feedback
---
Before any other human is asked to review a PR/MR (a chat review request, a reviewer assigned, a ping), Patrick reviews the whole diff himself. Give him `git diff origin/<default>...HEAD` (or the worktree path) and wait for his OK; only then draft the review request.

**Why:** "I review anything before it goes out", and for code, going out is the moment another human reviews it.

**How to apply:** treat "open the PR" and "ask for review" as separate steps with his diff review in between. Tools that assign reviewers or notify on PR creation (automation, approval rules, CODEOWNERS) count as asking; get his review before they run, or tell him they will notify. Related: [[approval-boundaries]].
