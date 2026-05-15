# /weekly-model-rebuild

Perform the weekly recursive model rebuild. Run on the last workday of the week, or on demand.

## Steps

1. Read `PREFERENCE_RULES.md`, `RULE_PERFORMANCE.md`, `CONTRADICTION_LOG.md`, all `DAILY_RECURSIVE_REVIEW.md` entries from this week.
2. Identify candidates for each rebuild task in `WEEKLY_MODEL_REBUILD.md`:
   - Duplicates to merge
   - Overly broad rules to split
   - Weak unsupported assumptions to archive
   - Confirmed patterns to promote (per promotion guard)
   - Rules with poor performance to downgrade
   - Failure conditions to add or update
   - Domain models to revise
3. Show all proposed changes to {{USER_NAME}} in a single batch. Each change cites:
   - The action (merge/split/archive/promote/downgrade/edit failure conditions)
   - The source data (which entries/predictions support the change)
   - The proposed new state
4. On {{USER_NAME}} approval, apply changes to:
   - `PREFERENCE_RULES.md` (with change log entries)
   - `RULE_PERFORMANCE.md` (reset trend, archive performance records on archived rules)
   - `02-Domain-Models/*.md` as needed
5. Generate 5-10 new question themes for next week, write to `QUESTION_GENERATOR.md`.
6. Append a dated rebuild block to `WEEKLY_MODEL_REBUILD.md`.
7. Update `SESSION_STATE.md`:
   - `Last Weekly Rebuild Date: YYYY-MM-DD`

## Do Not

- Do not rewrite the model wholesale. Each change is itemized and approved separately.
- Do not archive a rule with unresolved contradictions; resolve the contradiction first.
- Do not promote a rule that fails the promotion guard.

## Output Format

```
Weekly Rebuild YYYY-MM-DD

Accuracy trend vs. previous week: ...
Best-performing rules: [list]
Worst-performing rules: [list]

Proposed changes: N

[1] Action: promote
    Rule: RULE-###
    Reason: 4 confirmations across [restaurant-ops][franchise-readiness], accuracy 0.83
    Proposed new classification: Strong Rule
    Decision: [accept / revise / reject?]

...
```

Apply only what {{USER_NAME}} confirms.
