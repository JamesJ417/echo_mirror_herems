# Hermes Install

How the Decision Mirror agent runs on Hermes.

## Architecture

```
~/.hermes/profiles/<your-profile>/        <-- the AGENT (Hermes profile)
├── SOUL.md                                <-- system prompt / persona (read every turn)
├── config.yaml                            <-- model pin, agent config
├── auth.json                              <-- LLM provider credentials
├── .env                                   <-- Discord token, allowlists (gitignored)
├── skills/                                <-- 89 Hermes-bundled skills auto-synced
├── sessions/
└── ...

~/<your-vault-path>/                       <-- the MEMORY (Obsidian vault)
├── SOUL.md                                <-- vault-side operating contract
├── RAW_TRAINING_LOG.md
├── PREFERENCE_RULES.md
├── ...
└── commands/                              <-- slash command definitions
```

Two SOUL.md files exist by design:

- **Profile SOUL** (`~/.hermes/profiles/<name>/SOUL.md`) — system-prompt level, injected by Hermes every turn. Identity, hard rules, vault location.
- **Vault SOUL** (`<vault>/SOUL.md`) — read by the agent at session start. Detailed per-session workflow, file tool guidance, separation rules.

Keep them in sync but they serve different jobs. Profile SOUL is *who the mirror is*. Vault SOUL is *how the mirror operates this session*.

## Why Hermes (and not a custom Python bot)

Hermes already provides:

- File read/write tools (the mirror needs these to enforce prediction-locks)
- Profile isolation (multiple agents on one machine without bleed)
- Native Discord, Slack, WhatsApp, Telegram gateways (no `discord.py` to maintain)
- Cron jobs (for scheduled `/reflect` prompts)
- Skills system (for vault-specific operations)
- Session/memory management
- Auth handling for LLM providers

A custom Python bot reinvents all of this badly. Don't.

The cardinal sin is calling `hermes -z '<prompt>'` from a custom script and treating it like a stateless LLM API. That bypasses tools, skills, persona, sessions — everything that makes Hermes a real agent runtime. If your mirror can't write to its own training log, it can't enforce prediction-locks. If it can't enforce prediction-locks, it can't honestly score itself. If it can't honestly score itself, you're back to a journal.

## Install via setup.sh (recommended)

From the repo root:

```bash
./setup.sh
```

When it asks "Create Hermes profile now?" say yes. It runs:

```bash
hermes profile create <your-profile-name>
hermes profile alias <your-profile-name>
```

Then installs the persona, config, and (if you want) auth.

## Manual install

If you skipped profile creation in setup.sh:

```bash
cd hermes-profile-template
./install.sh
```

This script:

1. Creates the profile if it doesn't exist
2. Replaces the default Hermes Nous-Research SOUL with your customized persona
3. Copies the profile-local `config.yaml` (model pin: `gpt-5.5` by default)
4. Copies your global `~/.hermes/auth.json` into the profile (if profile-local auth is needed)
5. Backs up the original SOUL to `SOUL.md.default-backup`

Verify:

```bash
<your-profile-name> status --all
```

You should see:

- Model: gpt-5.5 (or whatever you pinned)
- Provider: OpenAI Codex (or your chosen provider)
- OpenAI Codex: ✓ logged in
- Gateway: running (if you started it)

## Vault path

The vault location is referenced inside the Hermes profile's SOUL.md. If you move the vault later, update both:

1. `~/.hermes/profiles/<name>/SOUL.md` — all the vault file paths
2. `<vault>/SOUL.md` — the self-referential paths

Then restart the gateway:

```bash
<your-profile-name> gateway restart
```

## Updates

Hermes ships its own updates. The profile is independent — Hermes upgrades won't overwrite your persona, config, or skills.

If you want to update Decision Mirror itself (new commands, new templates, refined questions), `git pull` in the cloned repo and re-run `setup.sh --update` to merge new templates without overwriting your customizations.

(The `--update` flag is on the roadmap; until then, manually diff and merge changes from `vault-template/` into your live vault.)
