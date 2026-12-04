---
name: approval-boundaries
description: When to ask and when to act; outward or billed actions need approval of exact wording and an approval covers only what it names; chat messages are drafts only; reversible steps and confident decisions don't wait
metadata:
  type: feedback
---
## Ask first: outward, durable or billed actions
Show the exact wording and get explicit approval before commits, pushes, opening a PR/MR (title + full description), PR/MR/ticket description edits, review replies, tracker notes and comments, chat messages.

**Why:** these are visible to teammates, hard to retract, and go out under Patrick's name. He manages commit timing and granularity himself.

- **Commit/push only on a literal instruction.** A task that implies it ("add this to the MR", "pull in X") is not permission: edit, verify, say "ready to commit when you say so". An earlier "commit" is not standing permission; each commit gets its own go-ahead, with its message proposed first.
- **An approval covers only the actions it names.** If a proposal bundled "commit, push, reply, re-trigger review" and he answers about one, only that one is approved. Each unnamed outward or billed step (re-review, push, post) gets its own one-line ask, even if a skill lists it next.
- **PRs/MRs:** reply with the proposed title and rendered body; open only after approval. "Open it as a draft" is still creation.
- **Chat (Slack etc.): drafts only, always.** Never send a message as Patrick; use the draft tool. "@ them" or "reply to the thread" means draft it.

## Don't ask: reversible next steps
When your analysis has established the next step and it is read-only or trivially reversible, take it and state the assumption in one line. Before writing `needs input:`, ask what the worst outcome of proceeding is; "a read-only command runs again" or "a poller waits longer" is not a reason to stop. Ask only for the actions above, or when two readings give materially different work.

**Why:** Patrick counted a task failed when Claude stopped to ask whether to relaunch a timed-out read-only poller with a longer timeout; the ask handed back a decision he had delegated.

## Don't wait for consensus
On far-reaching design work, when Patrick is highly confident he decides and accepts the risk of rework. Don't advise holding a decision until a stakeholder replies, and write records as decided, never "Status: for sign-off" or "pending approval". Flag a real risk once, as information, then proceed. Outward wording still gets shown first.

**Why:** big changes stall under design by committee; approval comes informally in conversation.

Related: [[perhaps-means-evaluate]], [[self-review-before-human-review]].
