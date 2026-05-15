# Rule Performance

Tracks how well each rule predicts {{USER_NAME}}. Updated every time a rule is cited in a prediction.

## Accuracy Formula

```text
Accuracy = (Correct + 0.5 * Partial) / Used in predictions
```

Counts:

- **Correct** — predicted both choice and reasoning.
- **Partial** — predicted choice but missed reasoning, OR predicted reasoning but wrong choice.
- **Wrong** — neither choice nor reasoning matched.

## Trend Labels

- improving | stable | degrading | uncertain

Use `uncertain` until at least 5 predictions exist.

## Recommended Actions

- keep — performing as expected
- strengthen — promotion candidate
- narrow — works only under certain conditions, narrow the rule
- split — bundles two patterns, split into two rules
- merge — duplicate of another rule, merge them
- lower confidence — accuracy dropping
- archive — repeated failures, no longer predictive

---

## Performance Record Template

```markdown
## RULE-### - Short Rule Name

Used in predictions: 0
Correct: 0
Partial: 0
Wrong: 0
Accuracy: n/a
Average User Accuracy Score: n/a
Last tested: never
Trend: uncertain

Prediction results:
- None yet.

Failure pattern:
- None known.

Recommended model action: keep
```

---

## Performance Records

(none yet — records are created automatically when a rule is first cited in a `/start-session` prediction)
