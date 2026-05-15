# Decision Mirror

A recursive decision-modeling framework. Train an AI agent to predict how *you* decide, then watch it get sharper over time as it learns from your actual reasoning.

This is not a chatbot memory folder. It is a living decision doctrine library — an Obsidian-compatible vault paired with a Hermes agent that predicts your answers before you give them, scores its predictions, and revises its rules when it's wrong.

## The Loop

```
Ask → Predict → You Answer → Score → Extract Rule → Test Rule → Revise Model → Generate Better Questions → Repeat
```

Basic memory says:

> You answered B.

Recursive memory says:

> You answered B because of Principle X.
> Principle X predicts future answers.
> When Principle X fails, revise it.
> Then generate better questions to test the revised principle.

Every rule is a hypothesis. A rule is useful only if it helps predict your future choices and reasoning.

## What You Get

- An **Obsidian vault** as the canonical memory layer
- A **Hermes profile** that acts as the agent, with profile-local persona, skills, and Discord gateway
- **Slash commands** for the recursive loop: `/start-session`, `/capture`, `/reflect`, `/review-today`, `/update-profile`, `/test-prediction`, `/show-rules`, `/generate-new-questions`, `/weekly-model-rebuild`
- **Three entry types** in the training log: scored Q/A predictions, free-text Captures, and operating Directives
- **Rule strength taxonomy** (Strong / Weak Preference / Context-Specific / One-Time Exception) with promotion and degradation guards
- **A starter question bank** of 20 cross-domain "getting to know you" questions; `/generate-new-questions` builds the rest as your mirror learns your shape

## Customize For Your Mirror

Decision Mirror is domain-agnostic. The same framework works whether you're modeling:

- An operator's decisions for an hourly team
- A founder's tradeoffs between speed and quality
- A parent's calls on autonomy vs. protection
- A pastor's discernment on counsel and conviction
- An investor's risk-vs-conviction posture
- A creative's edits, cuts, and commitments

Run `./setup.sh` and it asks **what mirror you're trying to create**, then customizes the vault, persona, and domain models for that frame.

## Values Filter

A Christian-Leadership lens is built in as one of the default domain models. It treats faith as a real input into decision-making — not a tag, not an aesthetic, but a filter that can override a profitable opportunity when conviction asks it to. If your faith is not Christian, the same domain model is structurally usable as a values-and-conscience lens; rename and adapt the language inside.

## Prerequisites

- [Hermes Agent](https://github.com/NousResearch/hermes-agent) installed and authenticated (the agent runtime — handles Discord, cron, file tools, sessions)
- [Obsidian](https://obsidian.md) (optional but strongly recommended for browsing the vault)
- A Discord bot if you want chat-style sessions outside terminal

## Quick Start

```bash
git clone https://github.com/JamesJ417/echo_mirror_herems
cd echo_mirror_herems
./setup.sh
```

`setup.sh` will:

1. Ask your name, the mirror you're building, your 3-5 primary domains
2. Create a customized vault at the path you choose
3. Optionally create the Hermes profile and wire it up

After setup:

```bash
<your-profile-name> chat
```

Then type `/start-session` to run your first scored prediction round, or `/capture <free text>` to log a real decision and route it through the engaged-mode workflow.

## Documentation

- [Philosophy](docs/PHILOSOPHY.md) — why prediction-locks, captures, and engaged mode matter
- [Hermes Install](docs/HERMES_INSTALL.md) — wiring the agent profile
- [Discord Setup](docs/DISCORD_SETUP.md) — native Hermes gateway, not a custom bot

## License

MIT. See [LICENSE](LICENSE).

## Acknowledgments

Built on top of [Hermes Agent](https://github.com/NousResearch/hermes-agent) by Nous Research. The recursive learning architecture borrows lightly from the spaced-repetition / forecasting-calibration tradition (Tetlock, Karpathy), but the goal is different: not better predictions about the world, better predictions about *you*.
