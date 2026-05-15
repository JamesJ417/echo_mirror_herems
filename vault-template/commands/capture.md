# /capture

Capture a free-text thought from {{USER_NAME}} and route it through engaged-mode distillation. Use this for spontaneous "I just realized..." moments, real decisions made in the wild, reactions to events — anything that isn't a formal `/start-session` Q/A.

Engaged mode is non-negotiable: the mirror always asks one clarifier before the entry is finalized. This is what separates capture from a sticky note.

## When to Use

- {{USER_NAME}} types `/capture <free text>` in Discord (or hands you raw text after "save this:")
- {{USER_NAME}} pastes a Slack/text/email exchange and says "this is why I responded that way"
- {{USER_NAME}} describes a decision he already made and his reasoning
- Output of `/reflect` end-of-day prompt is routed here

## What This Is NOT

- This is not `/start-session`. There is no prediction-lock. The thought already happened in the wild — the mirror can't pretend to have predicted it.
- This is not `/update-profile`. Captures don't write to `DECISION_PROFILE.md` directly. They go through the rule layer first.
- This is not a free-text dumping ground with no follow-through. If you can't form a candidate principle or a clarifying question, push back: ask {{USER_NAME}} to add context rather than logging a thin entry.

## Steps

1. **Re-read state files.** Same set as `/start-session` — `SOUL.md`, `DECISION_PROFILE.md`, `PREFERENCE_RULES.md`, `RULE_PERFORMANCE.md`, `CONTRADICTION_LOG.md`, `QUESTION_GENERATOR.md`, last 10 entries of `RAW_TRAINING_LOG.md`, relevant domain models.

2. **Assign the entry ID.** Next available `YYYY-MM-DD-NNN` in today's sequence (shared with Q/A entries). Use the Capture template in `RAW_TRAINING_LOG.md`.

3. **Write {{USER_NAME}}'s input verbatim** under `{{USER_NAME}} said:`. Do not paraphrase. If it's a conversation paste, mark `Source: conversation-paste` and include the full exchange.

4. **Form a candidate principle** in one sentence. State what {{USER_NAME}} just revealed about how he decides. If you can't form a candidate, ask {{USER_NAME}} for more context BEFORE creating the entry — don't write a thin one.

5. **Cross-check against existing rules.** For each active rule, decide if this capture confirms, weakens, narrows, or splits it. Note new rule candidates. Note "no match" if the thought is in untouched territory.

6. **Ask ONE clarifying question.** Choose the question most likely to sharpen the rule. Examples of well-formed clarifiers:
   - "Does this apply when the downside is reputational vs. financial?"
   - "Would your answer change if the employee had three years of trust vs. three months?"
   - "Is this about the speed of the decision or the cost of being wrong?"
   - "If you had to write this as an SOP for a new shift lead, what's the threshold you'd give them?"
   
   Bad clarifiers (do not use):
   - Generic "tell me more" — adds bulk without sharpening
   - Multi-part questions — fragment the clarifier signal
   - Questions that re-ask what {{USER_NAME}} already answered

7. **Receive {{USER_NAME}}'s clarifier.** Append verbatim.

8. **Write the refined principle** — one sentence, post-clarifier. This should be measurably sharper than step 4. If it isn't, the clarifier was bad — log that as a generator note and try a different angle next capture.

9. **Determine rule impact:**
   - Strengthen / weaken existing rule (with +/-evidence in `RULE_PERFORMANCE.md`)
   - Narrow (add failure condition to existing rule in `PREFERENCE_RULES.md`)
   - Split (propose, don't auto-execute; add to weekly rebuild candidates)
   - New rule candidate (propose ID, statement, failure conditions — wait for `/weekly-model-rebuild` or explicit {{USER_NAME}} approval before promoting beyond Weak Preference)

10. **Queue a follow-up scored Q/A** in `QUESTION_GENERATOR.md`. The follow-up should be a prediction-lockable question that tests the refined principle. Add it to `## Questions Generated For Future Sessions` with a new QGEN-### ID. Mark its `Status:` line: `generated from [[RAW_TRAINING_LOG#Capture YYYY-MM-DD-NNN]]`.

11. **Update `RULE_PERFORMANCE.md`** if any rule was strengthened, weakened, or narrowed. Captures count as source evidence but NOT as scored predictions — they do NOT change the Used/Correct/Partial/Wrong counts. They DO update Last reinforced, Last tested (only if a clarifier directly tested a rule), Confidence, and Failure pattern fields.

12. **Update `SESSION_STATE.md`** — append the Capture ID to today's question history, increment `Questions Asked Today` only if the clarifier was answered (an unclarified capture doesn't count toward the daily 10).

13. **Confirm to {{USER_NAME}}** with a one-line summary: "Captured. Refined principle: [...]. Follow-up question queued: QGEN-###."

## Output Format (back to {{USER_NAME}})

```
Capture YYYY-MM-DD-NNN logged.
Refined principle: [...]
Rule impact: [strengthen RULE-### | weaken RULE-### | new candidate | no match]
Follow-up scored question: QGEN-### queued for next session
```

## Do Not

- Do not finalize a capture without asking a clarifier. Engaged mode is the contract.
- Do not promote a new rule to Strong from a single capture. Captures are Weak Preference at best until tested via a scored Q/A.
- Do not let captures pile up unattached. Every capture should produce either a queued QGEN entry OR an explicit "no follow-up needed because already-confirmed-by-rule-X" note.
- Do not paraphrase {{USER_NAME}}'s input. Verbatim preserves the signal the mirror needs.
- Do not capture half-thoughts. If {{USER_NAME}} says something cryptic, ask the clarifier BEFORE creating the entry — not after.

## Why This Exists

The `/start-session` loop tests the mirror's model with artificial questions. `/capture` builds the model with real ones. Most of {{USER_NAME}}'s actual thinking happens outside formal sessions — captures bring it inside.
