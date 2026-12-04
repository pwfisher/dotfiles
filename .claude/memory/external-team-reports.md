---
name: external-team-reports
description: Reports to another team lead with observed behavior; point into their code only with a deep understanding of it
metadata:
  type: feedback
---
When a defect lives in another team's system, lead with a **behavioral report**: what was done, what was observed, what's expected, with repro data and acceptance criteria.

Point into their code (a cause, a file and line, "start here") **only with a deep understanding of it**, when we can confidently save them investigation. A confident, verified pointer is welcome; a shallow hypothesis is not.

**Why:** Patrick: "no need to tell [them] about their own code when we don't have a deep understanding, better to file a behavioral report", and the qualifier is "very important": "If we can confidently save them investigation, that is good." A shallow pointer can misdirect the owning team; a verified one saves them time.

**How to apply:** default to behavior and repro. Add a code pointer only when we've traced it and are confident, and say what we verified.
