---
name: match-formatting-when-appending
description: Content added to an existing sheet or doc takes on the whole style of what's around it, not the tool's defaults
metadata:
  type: feedback
---

Anything added to an existing spreadsheet or document matches the style of its surroundings, in every respect: whatever formatting the neighboring content shares, the new content shares too. Writing values through an API gives the tool's defaults, so the style has to be carried over on purpose, in the same pass.

**Why:** Patrick expects contextual formatting without being told. Picking out a few properties to set misses the rest; the rule is to match the style, not a list.

**How to apply:** Copy the format wholesale from a comparable existing row or block (in Sheets, `copyPaste` with `PASTE_FORMAT` from a neighbor row) rather than setting chosen properties one by one. Then read the new content's format back and compare it with its neighbors. Carry over the standing style, not one-off marks a person put on particular rows or cells.
