# /show-rules

Print `PREFERENCE_RULES.md` grouped by classification and performance.

## Steps

1. Read `PREFERENCE_RULES.md` and `RULE_PERFORMANCE.md`.
2. Group rules by classification:
   - Strong Rules
   - Weak Preferences
   - Context-Specific Patterns
   - One-Time Exceptions
   - Archived (if asked)
3. Within each group, sort by accuracy descending.
4. For each rule, show:
   - `RULE-###` - Short Name
   - Classification, Confidence
   - Evidence count, Accuracy, Trend
   - One-line rule statement
   - Failure conditions count
   - Last tested date

## Output Format

```
## Strong Rules

RULE-### - Short Name
  Confidence: N/5 | Evidence: X | Accuracy: 0.YZ | Trend: improving
  Rule: ...
  Failure conditions: K
  Last tested: YYYY-MM-DD

...

## Weak Preferences

...
```

If {{USER_NAME}} asks `/show-rules --domain restaurant-ops`, filter to rules tagged with that domain. If he asks `/show-rules --failing`, show only rules with accuracy < 0.5 or trend degrading.
