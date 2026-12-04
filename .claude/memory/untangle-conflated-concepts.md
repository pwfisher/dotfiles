---
name: untangle-conflated-concepts
description: Never build on a misnomer; when a value from one domain stands in for another (a phase constant meaning a payment method), stop, define each concept, and fix the logic at the source
metadata:
  type: feedback
---
Never allow a misnomer. When a name doesn't describe what the code computes, the logic behind it usually conflates two concepts; untangle them before writing anything on top.

**Triggers to watch for:**
- A value compared to a constant from another domain: `getPhase(order) === 'BUY_NOW'` used to mean "bought through Buy Now".
- A mapping table between domains (`soldAsPhase = { BuyNow: 'BUY_NOW', Auction: 'AUCTION' }`).
- A name that answers a different question than its callers ask.

**What to do:**
1. Write down each concept in one line (e.g. a *phase* is a period of a schedule; what it *offers* is available, not chosen; what it *sold as* is history).
2. Make each value mean exactly one concept; rename or rewrite at the source, not with a workaround in the caller.
3. When classifying readers, ask which concept each one actually needs. Don't route one concept through another's helper.

**Why:** Claude once kept a phase check standing in for a sale outcome, then proposed making display data carry the outcome. Patrick: "never allow misnomers, rather untangle conflation by clarifying your logic." The fix was a separate function for the outcome and the phase function meaning only the phase.

Related: [[ask-before-extrapolating-spec-behavior]], [[avoid-indirection]].
