---
name: data-names-follow-target-convention
description: A field named in a spec or by Patrick (purchasingPhase) names the data; use the target's casing convention (e.g. snake_case analytics props)
metadata:
  type: feedback
---
When a spec or Patrick names a value to pass ("pass purchasingPhase"), that is the data's canonical name, not the literal key. Use the destination's convention: if analytics event properties are snake_case, it's `purchasing_phase`, beside `listing_id`.

**Why:** Claude asked whether to follow a spec's camelCase spelling literally for a snake_case analytics prop; Patrick said to stop being quite so literal, since the target's convention is assumed.

**How to apply:** pick the convention of the code or payload being written without asking. A spec that spells it otherwise is unspecified on casing, not inaccurate: don't propose updating the spec or asking its owner to rename the field.
