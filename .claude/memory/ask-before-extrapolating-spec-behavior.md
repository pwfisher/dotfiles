---
name: ask-before-extrapolating-spec-behavior
description: When a ticket or design doesn't settle a behavior rule, ask Patrick to decide it before building; designs show sample states, not the full rule set
metadata:
  type: feedback
---
When building from a ticket and design, any behavior rule they don't settle (which states exist, what happens before start or after end, edge sequences) is Patrick's decision. Ask him before implementing; don't extrapolate the rule and report it afterward as a "decision for you". Copy and styling details the ticket explicitly delegates ("worked out while building") are fine to draft.

Designs show example states, not the whole logic. A board where the first step happens to be the active one doesn't mean earlier steps are hidden.

**Why:** Claude once dropped ended states from a UI because the design only showed the first one active. Patrick: "The design only shows the first phase being active by happenstance and does not show all cases. Where you're guessing on behavior, extrapolating the logic from the (incomplete) spec, ask me to make the logic decisions."

**How to apply:** while reading the spec, list each case it doesn't cover and ask about them together (AskUserQuestion, recommended option first) before writing that logic. Related: [[developer-first-for-open-questions]], [[perhaps-means-evaluate]].
