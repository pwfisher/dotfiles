---
name: code-comments
description: Default to no code comments; keep module/export rationale; never re-add comments Patrick cut; ticket keys only in TODO(KEY), AC ids never; a test enshrining a bug gets TODO(fix ticket)
metadata:
  type: feedback
---
Default to no comment. Patrick trims most of Claude's comments out of nearly every branch, including multi-line "why" blocks.

**Why:** code and tests carry the explanation. Narration restates the next line; a justification goes stale when the decision changes and inflates the diff. Reasoning that matters and isn't visible in code belongs in the PR or ticket.

**How to apply:**
- Write code with no comments, then add one back only where a reader would otherwise get it wrong: a non-obvious ordering constraint, a workaround for external behavior, a load-bearing guard. One to three short lines.
- Prefer a clearer name over a comment.
- Keep module- and export-level doc comments that explain a design's rationale; cut narration next to statements. ("`foo.currency` is self-explanatory, unless it's some unusual data format.")
- When Patrick deletes or shortens a comment, it stays deleted or short. Don't restore detail when editing nearby.
- When a change removes a comment's reason (a flag, branch or alternative path it argued against), delete the comment. Don't trim it to the leftover clause: what survives usually restates the code or justifies the only possible choice. Brief subagents the same way.
- A shared helper's doc says what it does, never who calls it. Naming callers couples the comment to code elsewhere and goes stale when callers change.
- Applies to test files.

## Ticket and AC references
- **Ticket keys** go in code only inside a `TODO(KEY)` naming a real follow-up story. Never in explanatory comments.
- **A test that knowingly enshrines a bug** (asserts today's wrong behavior) links to the fix with a `TODO(KEY)` naming the fix ticket and what the test should become, e.g. `// TODO(ABC-123): validation should reject this PUT with a 400; make this a 400 test`. File the ticket first if there isn't one.
- **TODO keys are debt.** Fine mid-epic; sweep and strip them before the epic's last story ships. A cleanup must not swap one key for another.
- **AC ids** (`AC-001`, "this is AC-005") never appear in committed code: not in comments, not in test names (`it('… (AC-004)')`).
- **Exception: a key as a data example.** When the code parses, resolves or validates ticket keys or ids itself, a key may appear as an example of the data. That shows the format; it isn't a pointer to a ticket.

**Why:** an explanatory key sends readers to a closed ticket for context the comment should carry; AC numbers mean nothing outside one ticket's QA plan. Keys belong in the PR title, description and changelog.

**How to apply:** write what the behavior is, not which ticket or AC demanded it. Before committing, `git diff -U0 | grep -E '^\+' | grep -oE '\b[A-Z][A-Z0-9]+-[0-9]+\b'` should be empty apart from TODOs. In mid-epic code review, note TODO keys as epic-exit cleanup, not findings.
