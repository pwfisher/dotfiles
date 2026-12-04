---
name: dont-revert-others-state
description: When a ticket, PR or branch state looks wrong, check who set it and ask; correct unilaterally only state I created this session
metadata:
  type: feedback
---
When a ticket, PR/MR or branch state looks off, check who set it: the tracker's history or changelog, `git log` and PR events name the actor in one call. State the user set minutes ago is a decision. Say what looks wrong and ask; correct unilaterally only state you created this session.

**Why:** a guessed "correction" undid a status and label Patrick had set deliberately, and was presented as a verification.

Related: [[approval-boundaries]].
