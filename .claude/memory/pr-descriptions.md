---
name: pr-descriptions
description: PR/MR descriptions are a human-friendly record; a summary with project shorthand unpacked, then grouped bullets under headings; no CI-pass claims; checklist ticks are Patrick's
metadata:
  type: feedback
---
A PR/MR description is a human-friendly record: someone reading it later, without the conversation, learns what changed and why. The code, tests and ticket carry the detail.

**Why:** Patrick found a wall of AI text impenetrable ("a quick outline gives the best overview"), then found a bare bullet list too thin: "Our MR descriptions suck. Let's add headings and a summary before the bullets." Shorthand like "Stage 4" means nothing to a later reader: "This is a human-friendly description for the record, so let's unpack that very contextual term."

**How to apply:**
- `## Summary` first: a few sentences on what the change is for and what it delivers, in plain words. Unpack project shorthand (a stage number, a slice name, a codename): say what it is, keeping the term in parentheses if it helps. A short bullet list of the main outcomes may follow.
- `## Changes`, grouped under `###` headings by area, chosen for that change. Imperative lowercase bullets, one per change: "rename `action_id` to `action`", "add `context` (alp|storefront)". Pipe notation for value sets.
- Prose sections only for what a reviewer can't derive from the diff: `## Decisions` (a deliberate non-change or design call), setup steps, or `### Also` for a secondary fix (one bullet saying what was wrong).
- Compress a situation into a label: "Flag off: no change."
- Delete template sections with nothing to say, and strip the template's instructional text. Leave the checklist unticked; ticking is Patrick's.
- **Never claim tests, lint or type-check pass.** CI requires them. Stating what coverage the PR adds is fine.

Org-specific templates and changelog rules live in that org's memory. Related: [[fetch-before-updating-descriptions]], [[link-every-reference]], [[writing-style]].
