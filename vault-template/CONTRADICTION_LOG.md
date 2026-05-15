# Contradiction Log

Tracks conflicts between new answers and existing rules. Every contradiction is resolved as: update, exception, mind change, or unclear.

Contradiction IDs are `CONTRA-###`, assigned in order.

## Resolution Types

- **update** — revise the rule and record the change in [[PREFERENCE_RULES]].
- **exception** — keep the rule active, add a failure condition.
- **mind change** — mark the old rule as superseded, create a replacement.
- **unclear** — lower confidence, generate a targeted future question.

## Workflow When A Contradiction Surfaces

1. State the conflict explicitly: "This appears to contradict [[RULE-###]], first observed on YYYY-MM-DD."
2. Add a new entry below.
3. Ask one clarifying question.
4. Record the resolution.
5. Apply the model action to `PREFERENCE_RULES.md` and `RULE_PERFORMANCE.md`.

Never silently overwrite. Every change leaves an audit trail.

---

## Entry Template

```markdown
## CONTRA-### - Short Name

Date:
Triggered by: [[RAW_TRAINING_LOG#Entry YYYY-MM-DD-NNN]]
Contradicted rule: [[RULE-###]]
Contradiction type: update | exception | mind change | unclear
User clarification:
Resolution:
Model action:
Linked evidence:
- [[RAW_TRAINING_LOG#Entry YYYY-MM-DD-NNN]]
```

---

## Entries

(none yet)
