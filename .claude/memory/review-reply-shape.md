---
name: review-reply-shape
description: Replies to code-review findings (AI or human) quote the finding title, then a bold one-word verdict, then the reasons
metadata:
  type: feedback
---
Reply shape, per review finding:
1. The finding's exact title as a `>` blockquote, so a reader needn't translate.
2. The verdict as the first word, in bold (**Fixed**, **Skipping**, etc).
3. The reasons.

Patrick's example:
```
> No test for a Buy Now Only listing

**Skipping**. The code has no Buy Now Only branch, so …
```

No pleasantries to bots ([[writing-style]]). Wording is approved before posting ([[approval-boundaries]]).
