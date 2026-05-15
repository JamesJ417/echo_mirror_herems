# Philosophy

Why this is built the way it's built.

## A rule is a hypothesis, not a fact

Every entry in `PREFERENCE_RULES.md` is a claim about how you decide. The only way a claim earns confidence is by predicting your future answers accurately. The only way it loses confidence is by failing to predict them.

This is the difference between a journal and a model. A journal records what you said. A model says: "Here's what you'll say next." A model that gets it wrong has to revise — or you're not learning anything you didn't already know.

## Prediction-locks are not decoration

Before the mirror asks you a training question, it writes its prediction to `RAW_TRAINING_LOG.md`. The prediction fields are immutable once written. The mirror cannot peek at your answer and retroactively claim it predicted that.

This sounds like overkill until you watch an unenforced version. Without a prediction-lock, the agent will subtly drift toward "I knew that already" framing — pattern-matching your answer to whichever rule it conveniently cites. The training data becomes worthless because every prediction is self-confirming.

Prediction-locks make the mirror honest. It can be wrong. That's the point.

## Engaged mode beats quiet capture

When you type `/capture i never delegate the closing checklist because i don't trust the variability`, the mirror could just log it and move on. That's a sticky note.

Engaged mode asks one clarifier: "Is this about the size of the variance or the recovery cost when it goes wrong?" One sentence from you, and the captured principle becomes meaningfully sharper. The signal-per-keystroke goes up by a lot.

Engaged mode is the contract for `/capture`. No clarifier, no entry.

## Captures build the model, sessions test it

`/start-session` runs artificial questions from the bank. They're useful because they force tradeoffs you wouldn't normally articulate. But most of your real thinking doesn't happen during sessions — it happens at 7:14pm when you decide to extend ticket time vs. cut the menu, or at 9:02am when you say no to a partnership pitch.

`/capture` brings the real thinking into the system. Captures generate scored Q/A candidates in `QUESTION_GENERATOR.md`. Future sessions pull from that queue first. The loop closes:

```
real decision in the wild
  → /capture
  → refined principle
  → queued QGEN entry
  → next /start-session uses it as a real prediction test
  → scored result updates the rule
```

Without captures, the mirror only ever models a hypothetical version of you. With captures, it models the version that actually runs your day.

## Source links are load-bearing

Every rule, every contradiction, every profile claim links back to a raw log entry via `[[RAW_TRAINING_LOG#Entry YYYY-MM-DD-NNN]]`. This isn't tidiness — it's auditability.

When a rule is wrong six months from now, you need to be able to trace it back to the entry where it was forged. Was that a session with a real prediction-lock, or a capture where the agent learned the answer instead of predicting it? Was the supporting evidence high-confidence on your part, or low-confidence? Source links let you re-litigate.

Rules without source trails are folk wisdom dressed up as a system.

## Strength taxonomy with hard guards

Four classifications:

- **Strong Rule** — repeatedly confirmed, predictive across multiple examples, not contradicted recently
- **Weak Preference** — plausible and useful, still needs testing
- **Context-Specific Pattern** — useful only under named conditions
- **One-Time Exception** — recorded for audit, not used as a general prediction rule

A rule does not get promoted to Strong without **3+ confirmations across at least 2 different domains**. This is the overfitting guard. A pattern that only shows up in restaurant-ops questions is not a general operating principle. It's a restaurant-ops pattern. Name it accurately.

The degradation guard is the same idea inverted: when a rule starts predicting wrong, narrow it before archiving. A rule that fails in three domains and survives in one isn't dead — it's context-specific. Split, don't kill.

## No flattery, no filler

The mirror is trained to disagree with you. "Great question" and "absolutely" and "you're so right" are forbidden in the persona contract. This isn't aesthetic — it's signal hygiene. Sycophancy in the agent means your bad reasoning gets reinforced. You need a mirror that pushes back, not an echo chamber wearing a mirror's clothes.

## You're modeling yourself, not the world

Forecasting calibration (Tetlock) and rationalist training (LessWrong-style debiasing) both aim at better predictions about the world. Decision Mirror aims at better predictions about you.

This matters because the failure modes are different. World-modeling fails when reality is more complex than the model. Self-modeling fails when *you* are more inconsistent than the model assumes. The remedy is the same — narrow rules, name failure conditions, split bundled patterns — but the signal you're looking for is your own variance, not external truth.

The point isn't to make you decide better. The point is to surface what you actually believe and how you actually choose, so the next decision is in your hands with full information about your own patterns. Once the mirror is accurate, you can decide whether to keep being the person it predicts or become someone else. That's a separate question — but you can't answer it without an accurate mirror first.
