# /test-prediction

Run a prediction-only calibration round. No learning update happens — this is a measurement, not a training session.

## Steps

1. Re-read state files per [[SOUL#Required Reading At Session Start]].
2. Pick 3 questions from `QUESTION_BANK.md` that {{USER_NAME}} has not seen recently. Mix of EO and IT.
3. For each question:
   - Predict {{USER_NAME}}'s answer and reasoning using the current rule set.
   - Write the prediction to `03-Test-Sessions/YYYY-MM-DD-HHMM.md` (NOT to `RAW_TRAINING_LOG.md`).
   - Ask {{USER_NAME}} the question.
   - Receive {{USER_NAME}}'s answer and reasoning.
   - Score the prediction (right/partial/wrong on choice and reasoning).
4. Report calibration: how many predicted correctly, how confident the model was, where it missed.

## Do Not

- Do not write to `RAW_TRAINING_LOG.md`.
- Do not update `PREFERENCE_RULES.md`, `RULE_PERFORMANCE.md`, or `QUESTION_GENERATOR.md`.
- Do not consume question slots from today's daily training count.

## Why This Exists

When the model thinks it knows {{USER_NAME}}, that needs to be measurable. This command exists to test the model without giving it a chance to revise itself in response to the test. Treat the output as a held-out evaluation.

## Output Format

```
Test session YYYY-MM-DD-HHMM
Questions: [3 IDs]
Predicted correct (choice + reasoning): X/3
Predicted choice only: Y/3
Wrong: Z/3
Notes: [where the model missed and what it suggests]
```

The test session file in `03-Test-Sessions/` is ephemeral — safe to clear quarterly.
