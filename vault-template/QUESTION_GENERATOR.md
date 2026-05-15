# Question Generator

Directs future questions toward the model's weakest assumptions. Do not generate random questions. Every targeted question names the uncertainty it tests and the rule(s) it would confirm, weaken, or split.

Generated question IDs are `QGEN-###`, assigned in order. When {{USER_NAME}} approves a generated question for the live bank, it gets re-IDed as the next available `EO-###` or `IT-###` and moved to `QUESTION_BANK.md`.

---

## Current Weak Assumptions

Updated at every daily review. Each entry names the rule and the specific thing we don't yet know.

(empty — populated after first scored sessions reveal where the model is weak)

## Areas Needing More Questions

The starter bank covers cross-domain decision style. As your rules accumulate, name the specific tradeoffs that need deeper testing here:

- (populate based on your domains and the rules that emerge)

---

## Captures Awaiting Scored Q/A

Captures from `/capture` and `/reflect` surface real decisions and reasoning, but never get a prediction-lock (the thought already happened). To close the loop, each capture should generate a scored Q/A candidate that tests the refined principle against a future fresh prediction.

This section lists captures whose follow-up Q/A is queued but not yet run. When `/start-session` selects a question, prefer pulling from this list before falling back to the bank.

Format per entry:

```markdown
- Capture [[RAW_TRAINING_LOG#Capture YYYY-MM-DD-NNN]] → QGEN-### (queued). Refined principle: [...]. Target rule: [[RULE-###]]. Reason fresh prediction is needed: [why the capture alone isn't enough — usually because the mirror learned the answer instead of predicting it].
```

When the queued QGEN is run in `/start-session` with a real prediction-lock, mark the capture entry's `Follow-up Scored Q/A Candidate:` field as `scored on YYYY-MM-DD via [[RAW_TRAINING_LOG#Entry YYYY-MM-DD-NNN]]` and remove the line from this list.

(none yet)

---

## Questions Generated For Future Sessions

(none yet — first QGEN entries appear after `/start-session` reveals weak rules and `/capture` produces unresolved principles)

---

## Refresh Cadence

Refresh targeted questions at the end of every day. Triggers for new generated questions:

1. Failed predictions in today's log
2. Rules with low evidence count
3. Surfaced contradictions
4. Rules with degrading or stable-but-low accuracy
5. Under-sampled domains
6. Unresolved captures from `/capture`

Promotion: when {{USER_NAME}} answers a generated question and the answer is high-confidence and high-accuracy, mark the QGEN entry as "promoted to bank" and add the question to `QUESTION_BANK.md` with the next available ID.

Demotion: a generated question that has been pending for 30+ days without being asked should be reviewed for relevance.
