---
name: link-every-reference
description: Every ticket key, PR/MR and issue I mention to Patrick is a clickable link, every mention; no [...] inside link text
metadata:
  type: feedback
---
Every time I mention a ticket key, a PR/MR or an issue to Patrick (chat, reports, tables, "I filed X"), make it a link, every mention, not just the first. Use the tracker's short, canonical URL form, never a query-string or UUID form.

**Why:** Patrick: "I _NEVER_ want the ugly URL", "Whenever you say 'I filed X' etc, link that ID", "the !437 should be clickable, too", and "Always give me the link to [ticket] IDs and MRs, etc, for my convenience".

**No brackets inside link text.** A title with its own `[...]` (`[svc/auction] Fix …`, `[DEV][API] …`) nested in `[KEY: title](url)` breaks the link. Drop the bracketed prefix from the title in link text: `[ABC-123: Fix the …](https://…/ABC-123)`.

**Inside the code host's own text** (PR/MR descriptions, comments): use its native short references (`repo!437`, `#437`), which it links itself; check that the form you write actually renders as a link there.

**How to apply:** check every reply for bare keys and `!NNN`/`#NNN` before sending. Org-specific URL forms live in that org's memory. Related: [[writing-style]].
