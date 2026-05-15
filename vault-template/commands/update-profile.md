# /update-profile

Propose updates to `DECISION_PROFILE.md` based on Strong Rules and repeated high-performing patterns. Requires {{USER_NAME}} approval before writing.

## Steps

1. Read `PREFERENCE_RULES.md` and `RULE_PERFORMANCE.md`.
2. Identify candidates for inclusion in `DECISION_PROFILE.md`:
   - Strong Rules with 3+ confirmations, no unresolved contradictions, and >= 0.6 accuracy.
   - Repeated patterns visible in `RULE_PERFORMANCE.md` even when individual rules are still Weak.
3. For each candidate, draft a one-sentence profile claim that:
   - States the principle in plain language.
   - Links back to the source rule(s) via `[[RULE-###]]`.
   - Slots into the correct profile section (Core Operating Principles, Risk Tolerance, etc.).
4. Show all proposed claims to {{USER_NAME}}. Ask which to accept, revise, reject.
5. Apply accepted claims. Add a one-line note to `PREFERENCE_RULES.md` change log: `YYYY-MM-DD - RULE-### - promoted-to-profile - [section]`.

## Do Not

- Do not write a profile claim without a source rule.
- Do not promote a rule to Strong here. That happens via the weekly rebuild or after explicit verification.
- Do not delete existing profile claims silently. If a claim is no longer supported, move it to a `## Archived` block at the bottom of the section with a date and reason.

## Output Format

```
Proposed profile updates: N

[1] Section: Core Operating Principles
    Claim: ...
    Source: [[RULE-###]] (X confirmations, Y accuracy)
    Status: [accept/revise/reject?]

...
```

Apply only what {{USER_NAME}} confirms.
