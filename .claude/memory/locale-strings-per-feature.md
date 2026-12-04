---
name: locale-strings-per-feature
description: Keep each locale string under the feature key that uses it; duplicate identical copy rather than hoisting to a shared parent key
metadata:
  type: feedback
---
Every user-facing string lives under its feature's key (`actionPanel.downloadManifest.noManifest`, not `actionPanel.noManifest`). Two features showing the same words each get their own key.

**Why:** a parent-level string has no owner or context and couples the features; when one wants new wording the other must move. Duplicated copy costs nothing.

**How to apply:** mirror the existing per-feature blocks and keep keys sorted. Don't create a shared key for a second consumer that doesn't exist yet.
