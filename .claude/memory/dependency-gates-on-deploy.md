---
name: dependency-gates-on-deploy
description: A runtime dependency on another service's deployed version is satisfied by a deploy in the verification environment, not by a Done ticket or a package version
metadata:
  type: feedback
---
Same-repo dependencies need only commit order. Cross-repo compile-time dependencies (a generated API client) are enforced by the build. The case that needs handling is a **runtime dependency on another service's deployed version**, which no manifest expresses (and client pins are often `'*'` or far behind the running service).

**Why:** a blocker shows Done when merged, while its release may still be propagating; dependents then get picked up against a service that doesn't have the change yet.

**How to apply:**
1. Is the blocker Done? That only means merged.
2. Which environment is the dependent work verified in? Check the test config and team process, not pipeline stage names.
3. Is the release carrying the change deployed there? Find the version in the CHANGELOG entry naming the ticket, and state version, environment reached and date on the blocker and each direct dependent.

Org-specific release process lives in that org's memory.
