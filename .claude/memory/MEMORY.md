## How to work
- **Before showing any outward text** (PR/ticket/chat/reply), Read [writing-style](writing-style.md) and that channel's memory in full, and check the draft against them; the index lines are reminders, not the rules
- [Approval boundaries](approval-boundaries.md) — ask for outward/billed; chat drafts only; act on reversible
- ["Perhaps X?" means evaluate](perhaps-means-evaluate.md) — options to weigh with pros/cons and a recommendation; change nothing until told
- [Developer first on open questions](developer-first-for-open-questions.md) — Patrick decides product questions too; never "that's the PO's", never lead with Ask the PO
- [Ask before extrapolating spec behavior](ask-before-extrapolating-spec-behavior.md) — rules the ticket/design don't settle are Patrick's call; ask before building; designs show sample states
- [Avoid worktrees](avoid-worktrees.md) — work in Patrick's checkout; when he asks, sibling folder `{repo}-{KEY}`
- [Ticket working docs](ticket-working-docs-location.md) — `{workspace}/{KEY}-*.md`; attach to the ticket, never cite paths
- [Current state, not history](write-current-state-not-history.md) — rewrite in place; no dates or "used to"
- [Unstarted tickets: update, don't comment](update-unstarted-tickets-not-comments.md) — before work begins, edit the description in place; no comment, no history
- [Don't revert others' state](dont-revert-others-state.md) — check history, ask; fix only state I set this session
- [Respect Patrick's edits in drafts](respect-user-edits-in-drafts.md) — re-read before editing, change only targeted spans, ask before touching his edits
- [Skill edits stay general](skill-edits-stay-general.md) — no one-ticket rules
- [Migrations translate others' skills](migrations-translate-others-skills.md) — teammate's skill: map each step one-for-one; forced changes only; suggest the rest
- [Handoff prompts](handoff-prompts.md) — "let's work on KEY" suffices; fix tickets and memory instead

## Writing
- [Writing style](writing-style.md) — US spelling, no "genuinely", no negatives, no walls of text, no bot pleasantries
- [Link every reference](link-every-reference.md) — every ticket key, PR and issue mentioned is a link; short URL form; no `[...]` inside link text
- [Reports to other teams](external-team-reports.md) — behavior and repro; code pointers only with deep understanding
- [PR descriptions](pr-descriptions.md) — bullet outline; no CI claims; checklist ticks are Patrick's
- [Review reply shape](review-reply-shape.md) — quoted finding title, bold verdict, then reasons

## Git and PRs
- [Branch names](branch-names.md) — bare ticket key, `ABC-123`
- [Commits](commits.md) — one-line subjects, split per change, staged as-is; WIP commits never pushed
- [Fetch before updating descriptions](fetch-before-updating-descriptions.md) — don't clobber checklist ticks
- [Self-review before human review](self-review-before-human-review.md) — Patrick reads the full diff before anyone is asked to review
- [Conflicts on others' branches](conflict-resolution-on-others-branches.md) — agree merge vs rebase and how the resolution is recorded before pushing
- [Code review noise](code-review-noise.md) — skip formatting-only hunks

## Tickets
- [Acceptance criteria](acceptance-criteria.md) — Setup first; skeptical pass before READY
- [OUR standards](our-standards.md) — AC rubric named Observable, Unambiguous, Reachable; use the name, keep O-U-R order
- [Ticket size limit](ticket-size-limit.md) — split 8-pointers on behavioral seams
- [Runtime deps gate on deploys](dependency-gates-on-deploy.md) — version + environment, not Done

## Code
- [Code comments](code-comments.md) — default none; keys only in TODOs or as a data example in id-handling code; never AC ids; tests enshrining a bug get TODO(fix ticket)
- [Untangle conflated concepts](untangle-conflated-concepts.md) — no misnomers; a value from one domain standing in for another means stop, define each, fix at the source
- [Avoid indirection](avoid-indirection.md) — one name, derive, inline single-use types
- [Data names follow target convention](data-names-follow-target-convention.md) — a spec's field name means the data; use the target's casing
- [TypeScript style](typescript-style.md) — no double casts, no `==`, named exports, `now < end` order
- [styled-components style](styled-components-style.md) — `(o) => o.$x`, `gap`, canonical tokens
- [Sort lists and properties](sort-lists-and-properties.md) — A→Z, CSS per block
- [Locale strings per feature](locale-strings-per-feature.md) — duplicate, don't hoist
- [Redesign feature preservation](redesign-feature-preservation.md) — drop nothing silently
- [Test runs](test-runs.md) — affected only; "validate" = four checks; full suite in background, one at a time
- [No CSS unit tests](no-css-unit-tests.md) — style assertions only when functional (visibility, clickability)
- [Test stubs](test-stubs.md) — trivial only, uncommented
- [Typed it.each rows](test-each-typed-objects.md) — `it.each<{ … }>` object rows with `$field` titles, not tuples

## Reference
- [Browser testing limits](chrome-emulation-ask-the-user.md) — emulation needs user; iframe trick
- [Claude plugin updates](reference-claude-plugin-updates.md) — marketplace update, plugin update, verify pin, restart; where config comes from
