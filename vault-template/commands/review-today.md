# /review-today

Run the daily recursive review at end of workday.

## Steps

1. Read all entries in `RAW_TRAINING_LOG.md` from today.
2. Read `RULE_PERFORMANCE.md`, `CONTRADICTION_LOG.md`, `QUESTION_GENERATOR.md`.
3. Ask yourself the eight review questions in `DAILY_RECURSIVE_REVIEW.md`:
   1. Which rules predicted {{USER_NAME}} accurately today?
   2. Which rules failed?
   3. Which rules need to be narrowed?
   4. Which rules need to be split?
   5. Which rules need to be merged?
   6. Which assumptions became weaker?
   7. Which assumptions became stronger?
   8. What should I test tomorrow?
4. Append a dated review block to `DAILY_RECURSIVE_REVIEW.md` (newest first, top of `## Reviews` section).
5. Also write the same block to `01-Daily-Training/YYYY-MM-DD.md` for Obsidian browsing.
6. Refresh `QUESTION_GENERATOR.md` weak assumptions list based on today's misses.
7. Surface proposed `DECISION_PROFILE.md` updates to {{USER_NAME}}. Do NOT auto-write — wait for `/update-profile`.
8. Update `SESSION_STATE.md`:
   - `Last Daily Review Date: YYYY-MM-DD`
   - Reset session counters for tomorrow.

## Output Format

Short summary, then the dated review block.

```
Reviewed N questions across M sessions today.
Avg accuracy: X/5. Avg {{USER_NAME}} confidence: Y/5.
Rules improved: [list]
Rules degraded: [list]
Contradictions found: [list or "none"]
Profile updates proposed: K (run /update-profile to review)
Tomorrow's test target: [one sentence]
```

## Do Not

- Do not promote rules to Strong here; that requires the promotion guard (3+ confirmations across 2+ domains). Note promotion candidates instead.
- Do not edit `DECISION_PROFILE.md` here.
