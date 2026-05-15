# Onboarding

Step-by-step from `git clone` to first scored prediction.

## 0. Prerequisites

- [Hermes Agent](https://github.com/NousResearch/hermes-agent) installed and authenticated to your LLM provider
- The `hermes` CLI on your PATH
- (Optional) [Obsidian](https://obsidian.md) for browsing the vault
- (Optional) A Discord bot if you want chat-style sessions outside terminal

Confirm Hermes is ready:

```bash
hermes --version
hermes profile list
```

## 1. Clone and run setup

```bash
git clone https://github.com/JamesJ417/echo_mirror_herems
cd echo_mirror_herems
./setup.sh
```

`setup.sh` walks you through:

| Prompt | What it does |
|---|---|
| **Your name** | Used in the agent's persona — "you are training [name]'s mirror" |
| **Mirror purpose** | One sentence: "model how I decide about my restaurant" / "model my parenting calls" / etc. This sets the agent's framing. |
| **Primary domains** | 3-5 areas of life/work the mirror covers. Used to generate starter domain models. |
| **Values filter** | Defaults to Christian-Leadership. You can keep, rename, or replace. |
| **Vault path** | Where the customized vault gets created. Default: `~/Decision-Mirror/` |
| **Profile name** | The Hermes profile name. Lowercase letters/digits/hyphens only. Default: `decision-mirror`. |
| **Create Hermes profile now?** | y/n — runs `hermes profile create` and `hermes profile alias` for you |

After setup, your vault exists at the path you chose, fully customized.

## 2. Install the Hermes profile (if you skipped in step 1)

If you said no to "Create Hermes profile now":

```bash
cd hermes-profile-template
./install.sh
```

It will ask for your vault path and profile name, then install persona, config, and auth.

## 3. (Optional) Wire Discord

If you want to interact with your mirror through Discord:

```bash
cd hermes-profile-template
./setup-discord.sh
```

Walks you through:

1. Create a Discord application + bot in the Developer Portal
2. Enable Message Content Intent
3. Paste the bot token into a GUI prompt (never enters shell history)
4. Set the allowed user ID and channel ID
5. Start the Hermes Discord gateway

## 4. First session

```bash
<your-profile-name> chat
```

Inside the chat, try:

```
/start-session
```

Your mirror will:

1. Read the vault state
2. Pick one Either/Or question and one If/Then question from the starter bank
3. **Write its prediction to the training log BEFORE asking** (this is the prediction-lock — non-negotiable)
4. Ask you the questions
5. Score its prediction against your answer
6. Extract a candidate rule
7. Update rule performance and queue follow-up questions

After ~10 scored sessions, your mirror should start making meaningfully accurate predictions about you in your declared domains.

## 5. Capture real decisions, not just artificial questions

Type `/capture <free text>` whenever you make a real decision in the wild:

```
/capture i just told my GM no to opening a third location this year because i don't trust the bench depth
```

Your mirror will:

1. Log the capture verbatim
2. Distill a candidate principle
3. Cross-check against existing rules
4. Ask one clarifying question (engaged mode)
5. Refine the principle and queue a scored follow-up question

Captures build the model. Sessions test it. Both are needed.

## 6. End of day

```
/reflect
```

Your mirror prompts: "Name one decision you made today. What drove it?" Then routes your answer through `/capture`.

```
/review-today
```

Summarizes the day's accuracy, proposed rule changes, and tomorrow's test targets.

## 7. Weekly

```
/weekly-model-rebuild
```

Promotes well-supported rules to Strong, downgrades failing ones, splits rules that bundle two patterns, archives the unsupported. Preserves audit trail in `PREFERENCE_RULES.md` change log.

## Troubleshooting

- **"OpenAI Codex: not logged in"** — Hermes profiles can have profile-local auth. Run `hermes auth` inside the profile or copy your global `~/.hermes/auth.json` into `~/.hermes/profiles/<name>/`.
- **"No messaging platforms enabled"** — Your `.env` is missing `DISCORD_BOT_TOKEN` value, or the token line is empty.
- **Discord answers in the wrong channel** — `DISCORD_FREE_RESPONSE_CHANNELS` doesn't restrict; use `DISCORD_ALLOWED_CHANNELS`. See [Discord Setup](docs/DISCORD_SETUP.md).
- **`<profile> chat` not found on PATH** — Run `hermes profile alias <profile-name>`.

For deeper debugging, run `<profile> doctor`.
