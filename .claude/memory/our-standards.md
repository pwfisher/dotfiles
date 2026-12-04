---
name: our-standards
description: Call the AC testability rubric "OUR standards": Observable, Unambiguous, Reachable, always in that order
metadata:
  type: feedback
---
Patrick names the acceptance-criteria testability rubric **OUR standards**: **O**bservable, **U**nambiguous, **R**eachable. Use the name and keep that order when listing them, in chat, tickets, AC reviews and skill text.

- **Observable:** a tester sees the result where QA looks (UI, a service response, an email or event), or the item is marked not QA-testable with what verifies it instead.
- **Unambiguous:** two testers given only the ticket set up the same state and reach the same pass or fail.
- **Reachable:** every precondition has a stated way to set it up in the test environment (account or role, data, flag key and route, time-dependent state, environment).

**Why:** Patrick coined it as a memorable shorthand for the skeptical-tester rubric behind his AC review and test-readiness work.

**How to apply:** say "OUR standards" where I'd otherwise list the three checks, and order any list O, U, R. Detail rules live in [[acceptance-criteria]].
