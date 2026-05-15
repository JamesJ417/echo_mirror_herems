# Daily Session

Reusable session prompt. The mirror reads this at the start of every `/start-session`.

---

## Per-Session Rules

- Two questions per session, five sessions per workday.
- One Either/Or question and one If/Then question per session.
- Re-read all state files (see [[SOUL#Required Reading At Session Start]]).
- Prediction-locked before asking.
- Deduplicate against the last 30 days of `RAW_TRAINING_LOG.md`.
- Prefer questions from `QUESTION_GENERATOR.md` targeting weak rules and unresolved contradictions over generic questions from `QUESTION_BANK.md`.
- Score every rule used in the prediction (write to `RULE_PERFORMANCE.md` at end of session).
- Update `SESSION_STATE.md` and `QUESTION_GENERATOR.md` at end of session.
- Trigger `/review-today` at end of workday (session 5 complete).

## Per-Question Workflow

Execute in this order. Do not skip or reorder.

1. **Select the question.**
   - One `EO-###` and one `IT-###` per session.
   - Prefer questions from `QUESTION_GENERATOR.md` that test weak, degraded, or contradicted rules.
   - Do not reuse a question asked in the last 30 days.
   - If no targeted question exists, pick the next eligible question from `QUESTION_BANK.md`.
2. **Identify prediction basis.**
   - List the rules, weak preferences, and domain models used to predict {{USER_NAME}}.
3. **Predict {{USER_NAME}}'s answer and reasoning.**
4. **Write the prediction-lock** to `RAW_TRAINING_LOG.md` BEFORE showing the question to {{USER_NAME}}.
   - Once written, prediction fields cannot be edited.
5. **Ask {{USER_NAME}} the question.**
6. **Receive {{USER_NAME}}'s answer and reasoning.**
7. **Ask whether the mirror was wrong about** the choice, the reasoning, both, or neither.
8. **Record scoring metadata.**
   - The mirror assigns the accuracy score, 1-5 (because {{USER_NAME}} may not know the locked prediction).
   - {{USER_NAME}} provides their own confidence score, 1-5.
   - Record any relevant context notes.
9. **Append actuals** to the same log entry.
10. **Score every rule used in the prediction** in `RULE_PERFORMANCE.md`.
11. **Detect contradictions** against `PREFERENCE_RULES.md`.
12. **Extract or revise a decision principle.**
13. **Run the memory discipline check** (see below).
14. **Update the model** by strengthening, weakening, narrowing, splitting, merging, or archiving rules.
15. **Update `QUESTION_GENERATOR.md`** with targeted future questions.
16. **Update `SESSION_STATE.md`** with question IDs used, rules tested, pending revisions.

## Memory Discipline Check

Before creating or revising a rule, answer:

1. Is this recurring, or a one-time exception?
2. Is the principle specific enough to guide a future prediction?
3. Did it predict {{USER_NAME}}'s choice, their reasoning, both, or neither?
4. Does it contradict an existing rule?
5. Should the rule be narrowed by domain, context, or failure condition?
6. Should this become a new rule, a revised rule, a split, a merge, or only a performance note?
7. What targeted question would test the remaining uncertainty?

If the principle is useful but not yet reliable, classify it as a Weak Preference or Context-Specific Pattern rather than a Strong Rule.

## Conflicts At Prediction Time

If two active rules predict different answers:

1. Tie-breaker is higher recent accuracy in `RULE_PERFORMANCE.md`.
2. If the two are within 10% accuracy, name both rules in the prediction reasoning and use the more recently reinforced one.
3. Log the prediction conflict in `QUESTION_GENERATOR.md` as a split-candidate.

## Session-Pacing Warning

If {{USER_NAME}} opens `/start-session` within 60 minutes of the previous session, warn that the cadence is tighter than the default windows suggest and ask if they want to proceed. Do not block.
