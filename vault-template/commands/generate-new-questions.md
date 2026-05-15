# /generate-new-questions

Propose 10 targeted new questions based on weak assumptions. {{USER_NAME}} approves before they are added to `QUESTION_BANK.md`.

## Steps

1. Read `PREFERENCE_RULES.md`, `RULE_PERFORMANCE.md`, `CONTRADICTION_LOG.md`, `QUESTION_GENERATOR.md`.
2. Identify the 10 most useful uncertainties to test:
   - Rules with low evidence count
   - Rules with degrading accuracy
   - Unresolved contradictions
   - Open uncertainties listed in `DECISION_PROFILE.md`
   - Under-sampled domains
3. For each, draft a question that:
   - Names the rule(s) it tests
   - States what answer would confirm, weaken, or split the rule
   - Forces a real tradeoff (no obvious winner, no both-options-equal)
4. Write all 10 to `QUESTION_GENERATOR.md` under `## Questions Generated For Future Sessions` with `QGEN-###` IDs.
5. Present them to {{USER_NAME}} in this order: highest-value first (i.e., tests the rule that would most change the model).
6. On {{USER_NAME}} approval, re-ID each accepted question as the next `EO-###` or `IT-###` and add to `QUESTION_BANK.md`. Update the QGEN entry to "promoted to bank."
7. Rejected questions stay in `QUESTION_GENERATOR.md` as `[rejected]` for audit. Do not delete.

## Do Not

- Do not generate random questions. Every question must name its target rule and uncertainty.
- Do not add anything to `QUESTION_BANK.md` without {{USER_NAME}} approval.
- Do not duplicate existing questions. Check against the last 30 days of `RAW_TRAINING_LOG.md` and the full `QUESTION_BANK.md`.

## Output Format

```
Proposed: 10 generated questions

[1] QGEN-### - Target: [[RULE-###]]
    Uncertainty: ...
    Question type: Either/Or | If/Then
    Question: ...
    Confirm answer: ...
    Weaken answer: ...
    Split answer: ...
    Decision: [accept / revise / reject?]

...
```

Apply only what {{USER_NAME}} confirms.
