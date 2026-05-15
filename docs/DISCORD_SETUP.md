# Discord Setup

The mirror talks to you through Discord (or terminal, or both). Discord runs through Hermes's native gateway — no custom bot code to maintain.

## Why Discord

- It's already on your phone, your desktop, and probably your home screen
- Hermes has a native Discord gateway — gateway start, gateway restart, gateway status all work out of the box
- You can `/capture` a thought during the day in seconds without opening a terminal
- The mirror can DM you at scheduled times (cron-driven `/reflect`)

You can skip Discord entirely and use the terminal (`<profile-name> chat`). It just changes the friction profile — terminal is more deliberate, Discord is more ambient.

## Create the Discord bot

1. Go to the [Discord Developer Portal](https://discord.com/developers/applications).
2. Click **New Application**. Name it whatever you want your mirror called (e.g., "Echo", "Mirror", "Compass").
3. In the left nav, click **Bot**. Click **Add Bot**.
4. **Critical:** scroll down to "Privileged Gateway Intents." Enable:
   - **Server Members Intent**
   - **Message Content Intent**
   (Without these, your bot will connect but never receive messages.)
5. Click **Reset Token** (or "Copy" if you just generated one). Save the token somewhere safe for the next step.
6. In the left nav, click **OAuth2 → URL Generator**. Check:
   - Scopes: `bot`
   - Bot Permissions: `View Channels`, `Send Messages`, `Read Message History`
7. Copy the generated URL and open it in your browser. Pick the server where your mirror should live.

## Find your user ID and channel ID

In Discord settings → Advanced → enable **Developer Mode**. Then right-click your username and "Copy User ID." Right-click the channel where you want the mirror to operate and "Copy Channel ID."

You'll need both as snowflake IDs (19 digits, all numeric).

## Run the Discord setup script

From the repo root:

```bash
cd hermes-profile-template
./setup-discord.sh
```

It will:

1. Ask which Hermes profile to configure (default: your active mirror profile)
2. Pop up a GUI password dialog (`zenity`) — paste the bot token here. GUI paste avoids putting the token in your shell history or scrollback.
3. Ask for your Discord user ID (allowlist — only you can address the mirror)
4. Ask for the home channel ID (the mirror responds in this channel + DMs only)
5. Write everything to `~/.hermes/profiles/<name>/.env` with `0600` permissions
6. Restart the gateway
7. Verify with `<profile-name> status --all`

If you don't have `zenity`, the script falls back to `read -s` (terminal silent input). Either way, the token never appears in your scrollback.

## Verify

```bash
<your-profile-name> status --all
```

You should see:

```
◆ Messaging Platforms
  Discord       ✓ configured
```

```
◆ Gateway Service
  Status:       ✓ running
```

Send a DM to your bot — type `/start-session` and you should get a real Hermes-agent response with persona, tools, vault read/write all active.

## Channel routing pitfall

`DISCORD_FREE_RESPONSE_CHANNELS` does NOT restrict the bot to a channel — it just makes that channel mention-free. To actually fence the bot:

```bash
DISCORD_ALLOWED_CHANNELS=<your_channel_id>
```

To explicitly silence a wrong channel:

```bash
DISCORD_IGNORED_CHANNELS=<wrong_channel_id>
```

The setup-discord.sh script handles this correctly, but if you edit `.env` later, remember the difference.

## If the bot connects but doesn't respond

Most common cause: Privileged Intents weren't enabled when you created the bot. Symptoms:

- `<profile-name> doctor` shows `PrivilegedIntentsRequired`
- Gateway logs show timeout

Fix: Developer Portal → your app → Bot → enable both Privileged Gateway Intents → restart the gateway.

## If your token leaks

Anything that ends up in a chat, a screenshot, a screen share, a paste buffer, or a shell scrollback should be considered compromised. Discord bot tokens are control-plane keys.

1. Discord Developer Portal → your app → Bot → **Reset Token**. The old one dies immediately.
2. Re-run `./setup-discord.sh` with the new token.

## Cron-driven daily reflection

Once you've used `/reflect` manually for a week, schedule it:

```bash
<your-profile-name> cron add reflect \
  --schedule "0 21 * * 1-5" \
  --message "Time to reflect: name one decision you made today and what drove it."
```

Weekdays at 9pm. The cron entry delivers the prompt via the gateway to your home channel. You respond in Discord. The mirror routes the response through `/capture`.

Adjust the schedule to your rhythm. Some find 9pm too late (decision fatigue distorts the answer). Others find 6pm too early (the day's not done). Experiment.
