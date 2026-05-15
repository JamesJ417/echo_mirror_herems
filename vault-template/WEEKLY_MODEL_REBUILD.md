# Weekly Model Rebuild

Run by `/weekly-model-rebuild` (or automatically at the end of the last workday of the week).

## Rebuild Tasks

1. Merge duplicate rules.
2. Split overly broad rules.
3. Archive weak unsupported assumptions.
4. Promote repeatedly confirmed patterns to Strong Rule (per promotion guard).
5. Downgrade rules with poor prediction performance.
6. Update failure conditions on rules that hit edge cases this week.
7. Update domain models in `02-Domain-Models/`.
8. Generate new targeted question themes for next week.

Do not rewrite the model wholesale. Preserve audit trails — every change leaves a note in `PREFERENCE_RULES.md` change log.

---

## Rebuild Template

```markdown
## Weekly Rebuild YYYY-MM-DD

Accuracy trend (vs. previous week):
Best-performing rules:
Worst-performing rules:
Rules to promote:
Rules to downgrade:
Rules to split:
Rules to merge:
Rules to archive:
Domain model updates:
Decision profile updates:
Question themes for next week:
Open uncertainties:
```

---

## Rebuilds

(newest first — appended below)

(none yet)
