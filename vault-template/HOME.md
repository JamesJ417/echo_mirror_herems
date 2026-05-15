# {{USER_NAME}}'s Decision Mirror Home

Start here when opening the vault in Obsidian.

The mirror runs as a Hermes profile at `~/.hermes/profiles/{{PROFILE_NAME}}/`. The profile's `SOUL.md` is the system-prompt-level identity; this vault is the durable memory the mirror reads and writes every session.

## Mirror Purpose

{{MIRROR_PURPOSE}}

## Agent

- [[SOUL]] — vault-side operating contract (hard rules, per-question workflow)
- [[SESSION_STATE]] — current day/session state
- [[daily_session]] — reusable session workflow

Profile-side identity (outside the vault, system-injected by Hermes): `~/.hermes/profiles/{{PROFILE_NAME}}/SOUL.md`. Keep these two in sync — vault SOUL is read by the mirror each session; profile SOUL is the system prompt every turn.

## Recursive Learning Loop

```mermaid
flowchart LR
  A[Ask] --> B[Predict]
  B --> C[{{USER_NAME}} Answers]
  C --> D[Score]
  D --> E[Extract Rule]
  E --> F[Test Rule]
  F --> G[Revise Model]
  G --> H[Generate Better Questions]
  H --> A
```

Captures (`/capture`, `/reflect`) feed the Predict → Compare loop with real-world reasoning instead of artificial bank questions. See [[QUESTION_GENERATOR#Captures Awaiting Scored Q/A]] for the bridge from capture to scored Q/A.

## Memory Tiers

### Raw Memory

- [[RAW_TRAINING_LOG]] — canonical append-only log. Three entry types: Q/A Entry, Capture, Directive.
- [[01-Daily-Training]] — daily browsing mirrors

### Processed Memory

- [[PREFERENCE_RULES]] — distilled decision rules (Strong / Weak Preference / Context-Specific / One-Time Exception)
- [[RULE_PERFORMANCE]] — rule prediction accuracy and trend
- [[CONTRADICTION_LOG]] — conflicts, exceptions, mind changes
- [[QUESTION_GENERATOR]] — targeted questions from weak assumptions + captures awaiting scored Q/A

### Executive Memory

- [[DECISION_PROFILE]] — how the mirror should act on {{USER_NAME}}'s decision model
- Domain models in `02-Domain-Models/` (one per primary domain — populated by `setup.sh`)

## Review Cycle

- [[DAILY_RECURSIVE_REVIEW]] — end-of-day review
- [[WEEKLY_MODEL_REBUILD]] — weekly cleanup and model rebuild
- [[04-Weekly-Summaries]] — weekly summary notes
- [[05-Archive]] — preserved retired/superseded material

## Command Prompts

- [[commands/start-session|/start-session]] — run one 2-question scored session
- [[commands/capture|/capture]] — engaged-mode free-text thought capture
- [[commands/reflect|/reflect]] — end-of-day reflection prompt → /capture
- [[commands/review-today|/review-today]] — daily recursive review
- [[commands/update-profile|/update-profile]] — propose DECISION_PROFILE updates
- [[commands/test-prediction|/test-prediction]] — calibration round, no learning update
- [[commands/show-rules|/show-rules]] — print rules grouped by classification
- [[commands/generate-new-questions|/generate-new-questions]] — propose targeted questions
- [[commands/weekly-model-rebuild|/weekly-model-rebuild]] — weekly rebuild pass

## Discord

The mirror runs Discord via Hermes's native gateway. Token and routing live in `~/.hermes/profiles/{{PROFILE_NAME}}/.env`. Start/restart with `{{PROFILE_NAME}} gateway start` / `... restart`. Status via `{{PROFILE_NAME}} status --all`.
