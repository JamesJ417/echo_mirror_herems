# Preference Rules

Distilled decision rules. Every rule has a stable ID, source trail, score fields, and failure conditions.

Rules are hypotheses — they earn or lose status based on prediction performance tracked in [[RULE_PERFORMANCE]].

## Classification

- **Strong Rule** — repeatedly confirmed, predictive across multiple examples, not contradicted recently.
- **Weak Preference** — plausible and useful, still needs testing.
- **Context-Specific Pattern** — useful only under named conditions.
- **One-Time Exception** — recorded for audit, not used as a general prediction rule.

## Promotion Guard

Do not promote to Strong Rule unless:

- 3+ confirmations across at least 2 domains or categories
- No unresolved contradictions
- Supporting answers had User Confidence Score >= 3

## Degradation Guard

- Lower confidence when a rule predicts the wrong choice OR predicts the right choice for the wrong reason.
- Narrow the rule when it works only under specific conditions.
- Split the rule when it bundles two different principles.
- Archive the rule when it repeatedly fails or its evidence has been superseded.

---

## Rule Template

```markdown
## RULE-### - Short Rule Name

Classification: Strong Rule | Weak Preference | Context-Specific Pattern | One-Time Exception
Status: Active | Archived | Superseded
Confidence: N/5
Evidence Count:
Contradictions:
Domains:
First observed:
Last reinforced:
Last tested:
Related rules:
- [[RULE-###]]

Rule:
{{USER_NAME}} ...

Failure conditions:
- If ...

Operating implication:
When the mirror is helping {{USER_NAME}} decide, it should ...

Evidence:
- [[RAW_TRAINING_LOG#Entry YYYY-MM-DD-NNN]]

Contradiction links:
- None known.

Revision history:
- YYYY-MM-DD:
```

---

## Active Rules

(none yet — your first rules will be extracted from `/start-session` predictions)

---

## Archived Rules

(rules moved here after being archived — never deleted, always preserved with reason)

---

## Change Log

Format: `YYYY-MM-DD - RULE-### - [action] - reason - linked entry`

Actions: created | strengthened | weakened | narrowed | split | merged | archived | superseded

(empty)
