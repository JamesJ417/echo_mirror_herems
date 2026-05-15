# Raw Training Log

Append-only raw memory. Every training entry goes here. This is the canonical source — daily files in `01-Daily-Training/` are mirrors for Obsidian browsing.

Three entry types live here:

- **Q/A Entry** — `Entry YYYY-MM-DD-NNN` — a prediction-locked training question with scored prediction. Comes from `/start-session`.
- **Directive** — `Directive YYYY-MM-DD-X` (letters A, B, C...) — meta-level guidance from {{USER_NAME}} about how the mirror should operate. No prediction-lock. Updates `DECISION_PROFILE.md`, not the rule set.
- **Capture** — `Capture YYYY-MM-DD-NNN` — free-text thought capture from `/capture` or `/reflect`. No prediction-lock (the thought already happened in the wild). Engaged-mode workflow: distill candidate principle → cross-check rules → ask one clarifier → record refined principle → propose rule impact → queue scored follow-up question in `QUESTION_GENERATOR.md`.

Entry IDs for Q/A and Capture share the `YYYY-MM-DD-NNN` daily sequence — a Capture and a Q/A on the same day will not share an NNN.

---

## Entry Template

```markdown
## Entry YYYY-MM-DD-NNN

Question ID:
Question Type: Either/Or | If/Then
Category Tags: [category-1][category-2]
Question:

Prediction Basis:
- [[RULE-###]]
- [[Domain Model Name]]

Agent Predicted Answer:
Agent Predicted Reasoning:
--- prediction locked at HH:MM ---

User Actual Answer:
User Actual Reasoning:
Was the agent wrong about: choice | reasoning | both | neither
Accuracy Score: 1-5
User Confidence Score: 1-5
Context Notes:

What the Agent Got Right:
What the Agent Missed:
Extracted Principle:

Rule Impact:
- Strengthen:
- Weaken:
- Narrow:
- Split:
- Merge:
- Archive:

Related Rule:
Related Contradiction:
Generated Follow-Up Question:
Tags:
```

## Capture Template

```markdown
## Capture YYYY-MM-DD-NNN

Time: HH:MM
Mode: engaged | quiet | daily-reflection
Source: discord | chat | voice | conversation-paste

User said:
[verbatim or near-verbatim free text]

Candidate Principle (mirror's first read):
[one sentence — what the mirror thinks {{USER_NAME}} just revealed]

Cross-check vs. Existing Rules:
- Confirms: [[RULE-###]] (because...)
- Weakens: [[RULE-###]] (because...)
- New rule candidate: [name, one-line statement]
- No match found: yes/no

Clarifying Question Mirror Asked:
[one focused question — the one most likely to sharpen the rule]

User's Clarifier:
[response]

Refined Principle:
[one sentence — post-clarifier, sharper than the first read]

Rule Impact:
- Strengthen: [[RULE-###]] (+1 evidence, source = this capture)
- Weaken: [[RULE-###]]
- Narrow: [[RULE-###]] (add failure condition: ...)
- Split: [[RULE-###]] (proposed split into ... and ...)
- New rule candidate (proposed RULE-###): [statement + failure conditions]

Follow-up Scored Q/A Candidate:
[proposed question to ask in /start-session, prediction-lockable, designed to test the refined principle]

Tags: [capture][mode-engaged][domain-tags]
```

## Directive Template

```markdown
## Directive YYYY-MM-DD-X

Time: HH:MM
Source: discord | chat | conversation-paste

User said:
[verbatim guidance about how the mirror should operate]

Directive Type: communication-preference | operating-lens | scope-narrowing | other
Affected Files: DECISION_PROFILE.md sections — [list]
Rule Impact: none (directives don't update PREFERENCE_RULES; they update DECISION_PROFILE)

Action Taken:
- Updated DECISION_PROFILE.md sections: [...]
- Source link: [[RAW_TRAINING_LOG#Directive YYYY-MM-DD-X]]

Tags: [directive][...]
```

---

## Daily Summaries

(written at the top by `/review-today` — newest first)

---

## Entries

(none yet — first scored entry will appear here after `/start-session`)
