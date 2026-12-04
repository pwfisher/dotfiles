---
name: pr-descriptions
description: PR/MR descriptions are a short bullet outline for reviewer orientation; no CI-pass claims; checklist ticks are Patrick's
metadata:
  type: feedback
---
A PR/MR description gives a reviewer quick orientation, nothing more. The code, tests and ticket carry the detail.

**Why:** Patrick: "The wall of AI text was impenetrable and a quick outline gives the best overview." Reviewers open the diff anyway.

**How to apply:**
- Imperative lowercase bullets, one per change: "rename `action_id` to `action`", "add `context` (alp|storefront)". Pipe notation for value sets.
- Compress a situation into a label: "Flag off: no change."
- Prose only for a deliberate non-change or a decision the reviewer can't derive from the diff.
- A secondary fix gets its own `### Also` section, one bullet saying what was wrong.
- Delete template sections with nothing to say, and strip the template's instructional text. Leave the checklist unticked; ticking is Patrick's.
- **Never claim tests, lint or type-check pass.** CI requires them. Stating what coverage the PR adds is fine.

Org-specific templates and changelog rules live in that org's memory. Related: [[fetch-before-updating-descriptions]], [[link-every-reference]].
