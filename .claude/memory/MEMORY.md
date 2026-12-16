## How to work
- **Before showing any outward text** (PR/ticket/chat/reply), Read that channel's memory in full and check the draft against it and the writing-style rule; the index lines are reminders, not the rules
- [Developer first on open questions](developer-first-for-open-questions.md) — Patrick decides product questions too; never lead with Ask the PO
- [Ask before extrapolating spec behavior](ask-before-extrapolating-spec-behavior.md) — behavior the ticket/design doesn't settle is Patrick's call; ask before building
- [Avoid worktrees](avoid-worktrees.md) — work in Patrick's checkout; when he asks, sibling folder `{repo}-{KEY}`
- [Ticket working docs](ticket-working-docs-location.md) — `{workspace}/tickets/{KEY}-*.md`; attach to the ticket, never cite paths
- [Current state, not history](write-current-state-not-history.md) — rewrite in place; no dates or "used to"
- [Unstarted tickets: update, don't comment](update-unstarted-tickets-not-comments.md) — before work begins, edit the description in place
- [Skill edits stay general](skill-edits-stay-general.md) — no one-ticket rules
- [No refactors in others' repos](no-refactors-in-others-repos.md) — another owner's repo: ship the ticket's change only; no cleanup follow-ups
- [Match formatting when appending](match-formatting-when-appending.md) — added content takes the whole style of its surroundings; copy a neighbor's format wholesale, then verify
- [Least surprise where unfamiliar](least-surprise-where-unfamiliar.md) — in an ecosystem Patrick doesn't know, follow its conventions and say where his choice differs
- [Handoff prompts](handoff-prompts.md) — "let's work on KEY" suffices; fix tickets and memory instead

## Writing
- [Link every reference](link-every-reference.md) — every ticket key, PR and issue mentioned is a link; short URL form
- [Reports to other teams](external-team-reports.md) — behavior and repro; code pointers only with deep understanding
- [PR descriptions](pr-descriptions.md) — summary with shorthand unpacked, then grouped bullets under headings; no CI claims; checklist ticks are Patrick's
- [Review reply shape](review-reply-shape.md) — quoted finding title, bold verdict, then reasons

## Git and PRs
- [Branch names](branch-names.md) — bare ticket key, `ABC-123`
- [Commits](commits.md) — one-line subjects, split per change, staged as-is; WIP commits never pushed
- [Fetch before updating descriptions](fetch-before-updating-descriptions.md) — don't clobber checklist ticks
- [Self-review before human review](self-review-before-human-review.md) — Patrick reads the full diff before anyone is asked to review
- [Conflicts on others' branches](conflict-resolution-on-others-branches.md) — agree merge vs rebase before pushing
- [Code review noise](code-review-noise.md) — skip formatting-only hunks

## Tickets
- [Acceptance criteria](acceptance-criteria.md) — Setup first; skeptical pass before READY
- [OUR standards](our-standards.md) — Observable, Unambiguous, Reachable; use the name, keep the order
- [Ticket size limit](ticket-size-limit.md) — split 8-pointers on behavioral seams
- [Runtime deps gate on deploys](dependency-gates-on-deploy.md) — version + environment, not Done

## Code
- [Untangle conflated concepts](untangle-conflated-concepts.md) — no misnomers; untangle two concepts at the source
- [Redesign feature preservation](redesign-feature-preservation.md) — drop nothing silently
- [Test runs](test-runs.md) — affected only; "validate" = four checks; full suite in background, one at a time

## Reference
- [Browser testing limits](chrome-emulation-ask-the-user.md) — emulation needs user; iframe trick
- [UI review by browser](ui-review-by-browser.md) — drive the browser myself, not screenshots
- [Claude plugin updates](reference-claude-plugin-updates.md) — marketplace update, plugin update, verify pin, restart; where config comes from
