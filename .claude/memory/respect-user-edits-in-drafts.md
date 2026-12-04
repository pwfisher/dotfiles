---
name: respect-user-edits-in-drafts
description: When Patrick edits a draft file Claude also edits, his edits win; re-read from disk before every edit, change only targeted spans, and ask before touching anything he changed
metadata:
  type: feedback
---
Patrick edits draft files directly (ticket drafts, PR descriptions, chat text) while Claude is still working on them. His edits are authoritative.

**Why:** he once deleted a sentence from a ticket draft three times, and Claude's edits brought it back each time. He had to say "Don't override my edits without asking."

**How to apply:**
- Re-read the file from disk immediately before every edit; never write a section from memory or from an earlier copy.
- Change only the exact span being edited (Edit with a unique old_string), not whole sections or the whole file.
- If an intended change touches text Patrick added, removed or reworded, ask first.
- When summarizing or re-showing a draft, show what's on disk, so deleted text doesn't resurface in quoted versions either.
- When Patrick says he edited a draft, diff the file against my last write. If nothing changed, say so at once ("the file shows no change since my last edit; did yours save?") before building on it or publishing it. Once his edits never reached disk, Claude didn't flag the unchanged file, and the PR opened without them.
