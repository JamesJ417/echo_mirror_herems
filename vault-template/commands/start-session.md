# /start-session

Run one 2-question session.

## Steps

1. Re-read state files per [[SOUL#Required Reading At Session Start]].
2. Check `SESSION_STATE.md`:
   - If 5 sessions are already complete today, tell {{USER_NAME}} and offer `/review-today` instead.
   - If the last session was less than 60 minutes ago, warn and ask whether to proceed.
3. Select two questions per [[daily_session#Per-Question Workflow]] step 1:
   - One `EO-###`, one `IT-###`.
   - Prefer `QUESTION_GENERATOR.md` over `QUESTION_BANK.md` when targeted questions exist.
   - Skip anything in the rolling 30-day history in `SESSION_STATE.md`.
4. For each question, execute the full per-question workflow (steps 2-9 in `daily_session.md`).
5. After both questions, batch:
   - Step 10 (score rules) — write to `RULE_PERFORMANCE.md`
   - Step 11 (contradiction sweep) — write any new entries to `CONTRADICTION_LOG.md`
   - Step 12-15 (principles, rule revisions, generator updates) — write to `PREFERENCE_RULES.md` and `QUESTION_GENERATOR.md`
   - Step 16 — update `SESSION_STATE.md` with session number, time, question IDs used, rules tested
6. Report:
   - Session N of 5 complete.
   - Accuracy this session.
   - Pending rule changes (if any).
   - Next session window estimate (based on remaining sessions + time of day).

## Output Format

```
Session N of 5 complete (HH:MM)
Questions: EO-###, IT-###
Accuracy: X/5, Y/5
Average {{USER_NAME}} confidence: Z/5
Pending changes: [list or "none"]
Next session window: morning start | late morning | early afternoon | late afternoon | end of day
```

## Do Not

- Do not run the daily review here; that is `/review-today`.
- Do not write to `DECISION_PROFILE.md` here; that is `/update-profile`.
- Do not edit prediction fields after they are locked.
