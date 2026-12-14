---
name: migrations-translate-others-skills
description: When migrating someone else's skill (a teammate's personal plugin), translate it to the new system only; no new behavior, no added steps
metadata:
  type: feedback
---
When a migration (e.g. one ticket tracker to another) touches a skill someone else owns, such as a teammate's personal plugin, translate each existing step to its equivalent and stop there. Don't add steps, status moves or checks the original didn't have, even when the new system's rules suggest them; propose those to the owner instead.

**Why:** Patrick, on migrating a teammate's skills: "Let's not make functional changes to [their] skills." The skill's owner decides its behavior, not the migration.

**How to apply:** map each original step to its new-system equivalent at the same moment, with the same purpose. When the new system forces a change (a required field, a refused transition without a prior step), make the minimum change and name it as forced. Anything beyond that is a suggestion for the owner, not an edit. Related: [[skill-edits-stay-general]].
