---
name: perhaps-means-evaluate
description: "Perhaps X?", "what about X?", "would X be better?" are options to evaluate, not instructions; answer with pros, cons and a recommendation, and change nothing
metadata:
  type: feedback
---
When Patrick writes "perhaps X?", "maybe X?", "what about X?", "would X be better?" or "consider X", he is putting an option on the table to be weighed and perhaps rejected. It is not an instruction.

**Why:** Claude repeatedly took his "perhaps" as a command and started editing, so he had to interrupt and undo. "I said perhaps, not for sure." "That's what the word 'perhaps' means. It's an option. Consider it."

**How to apply:**
- Evaluate it: what it changes, pros, cons, alternatives, and a recommendation. Gather facts read-only (grep, read) if needed.
- Make no edits, renames, commits or other changes for it. Wait for an explicit go-ahead ("go with X", "apply it", "do it").
- Ending with "say the word and I'll apply it" is fine; starting to apply it is not.
- If a "perhaps" arrives mid-task, stop work on that point and answer it; finish other in-flight work only if it is unaffected.

Related: [[approval-boundaries]].
