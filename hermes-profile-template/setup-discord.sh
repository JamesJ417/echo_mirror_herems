#!/usr/bin/env bash
# Wire Discord native gateway for the mirror profile.
# Token is entered via GUI (zenity) or terminal silent input — never appears in shell history.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Profile name
read -r -p "Hermes profile name (default: decision-mirror): " PROFILE_NAME
PROFILE_NAME=${PROFILE_NAME:-decision-mirror}

PROFILE_DIR="$HOME/.hermes/profiles/$PROFILE_NAME"
ENV_FILE="$PROFILE_DIR/.env"

if [[ ! -d "$PROFILE_DIR" ]]; then
  echo "Profile dir missing: $PROFILE_DIR" >&2
  echo "Run install.sh first." >&2
  exit 1
fi

# Allowed user ID
echo ""
echo "Find your Discord user ID:"
echo "  Discord Settings → Advanced → enable Developer Mode"
echo "  Right-click your username → Copy User ID"
echo ""
read -r -p "Your Discord user ID (19-digit snowflake): " DISCORD_USER_ID
if ! [[ "$DISCORD_USER_ID" =~ ^[0-9]{17,20}$ ]]; then
  echo "Doesn't look like a Discord user ID (expected 17-20 digits)." >&2
  exit 1
fi

# Channel ID
echo ""
echo "Right-click the channel where the mirror should operate → Copy Channel ID"
echo ""
read -r -p "Home channel ID (19-digit snowflake): " DISCORD_CHANNEL_ID
if ! [[ "$DISCORD_CHANNEL_ID" =~ ^[0-9]{17,20}$ ]]; then
  echo "Doesn't look like a Discord channel ID." >&2
  exit 1
fi

# Token — prefer zenity GUI, fall back to terminal silent input
TOKEN=""
if command -v zenity >/dev/null 2>&1; then
  TOKEN=$(zenity --password --title="Mirror Discord Bot Token" --text="Paste the bot token (Ctrl+V works here):" 2>/dev/null || true)
else
  read -s -p "Paste bot token (input hidden): " TOKEN && echo
fi

if [[ -z "$TOKEN" ]]; then
  echo "No token entered. Nothing changed." >&2
  exit 1
fi

# Light sanity check: Discord bot tokens are 3 dot-separated parts, 50-120 chars
parts=$(awk -F. '{print NF}' <<<"$TOKEN")
len=${#TOKEN}
if [[ "$parts" -ne 3 || "$len" -lt 50 || "$len" -gt 120 ]]; then
  echo "That does not look like a Discord bot token (got $len chars, $parts dot-parts; expected 3 parts, 50-120 chars)." >&2
  unset TOKEN
  exit 1
fi

# Render .env from template
sed \
  -e "s|^DISCORD_BOT_TOKEN=.*|DISCORD_BOT_TOKEN=${TOKEN}|" \
  -e "s|^DISCORD_ALLOWED_USERS=.*|DISCORD_ALLOWED_USERS=${DISCORD_USER_ID}|" \
  -e "s|^DISCORD_ALLOWED_CHANNELS=.*|DISCORD_ALLOWED_CHANNELS=${DISCORD_CHANNEL_ID}|" \
  -e "s|^DISCORD_HOME_CHANNEL=.*|DISCORD_HOME_CHANNEL=${DISCORD_CHANNEL_ID}|" \
  -e "s|^DISCORD_HOME_CHANNEL_NAME=.*|DISCORD_HOME_CHANNEL_NAME=${PROFILE_NAME}|" \
  -e "s|^DISCORD_FREE_RESPONSE_CHANNELS=.*|DISCORD_FREE_RESPONSE_CHANNELS=${DISCORD_CHANNEL_ID}|" \
  "$SCRIPT_DIR/.env.template" > "$ENV_FILE"
unset TOKEN

chmod 600 "$ENV_FILE"

echo ""
echo "Wrote $ENV_FILE (0600 perms)."
echo ""
echo "Restarting gateway..."
"$PROFILE_NAME" gateway restart 2>&1 || hermes profile alias "$PROFILE_NAME" 2>/dev/null && "$PROFILE_NAME" gateway restart

echo ""
echo "Status:"
"$PROFILE_NAME" status --all | grep -A1 -E "Discord|Gateway" || true
echo ""
echo "If Discord shows ✓ configured and Gateway shows running, you're set."
echo "If not: enable Privileged Intents in Discord Developer Portal → Bot → Privileged Gateway Intents."
