#!/usr/bin/env bash
# Install or update the Hermes profile for your Decision Mirror.
# Used standalone if you didn't accept "Create profile now?" in setup.sh.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Parse args
VAULT_DIR=""
PROFILE_NAME=""
USER_NAME=""
MIRROR_PURPOSE=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --vault) VAULT_DIR="$2"; shift 2 ;;
    --profile) PROFILE_NAME="$2"; shift 2 ;;
    --user) USER_NAME="$2"; shift 2 ;;
    --purpose) MIRROR_PURPOSE="$2"; shift 2 ;;
    -h|--help)
      echo "Usage: $0 [--vault PATH] [--profile NAME] [--user NAME] [--purpose 'sentence']"
      echo "All flags optional — you'll be prompted for what's missing."
      exit 0
      ;;
    *) echo "Unknown arg: $1" >&2; exit 1 ;;
  esac
done

# Fill in missing values interactively
if [[ -z "$VAULT_DIR" ]]; then
  read -r -p "Vault path: " VAULT_DIR
fi
if [[ ! -d "$VAULT_DIR" ]]; then
  echo "Vault dir not found: $VAULT_DIR" >&2
  echo "Run ./setup.sh first to create the vault." >&2
  exit 1
fi

if [[ -z "$PROFILE_NAME" ]]; then
  read -r -p "Hermes profile name (default: decision-mirror): " PROFILE_NAME
  PROFILE_NAME=${PROFILE_NAME:-decision-mirror}
fi
if ! [[ "$PROFILE_NAME" =~ ^[a-z0-9][a-z0-9_-]{0,63}$ ]]; then
  echo "Invalid profile name. Must match [a-z0-9][a-z0-9_-]{0,63}" >&2
  exit 1
fi

if [[ -z "$USER_NAME" ]]; then
  read -r -p "Your name: " USER_NAME
  USER_NAME=${USER_NAME:-User}
fi

if [[ -z "$MIRROR_PURPOSE" ]]; then
  read -r -p "One-sentence mirror purpose: " MIRROR_PURPOSE
  MIRROR_PURPOSE=${MIRROR_PURPOSE:-Model how I make decisions.}
fi

if ! command -v hermes >/dev/null 2>&1; then
  echo "hermes CLI not found on PATH." >&2
  echo "Install Hermes first: https://github.com/NousResearch/hermes-agent" >&2
  exit 1
fi

PROFILE_DIR="$HOME/.hermes/profiles/$PROFILE_NAME"

# Create profile if missing
if hermes profile list 2>&1 | grep -q " $PROFILE_NAME "; then
  echo "Profile $PROFILE_NAME exists. Updating in place."
else
  hermes profile create "$PROFILE_NAME"
  hermes profile alias "$PROFILE_NAME" 2>/dev/null || true
fi

# Back up default SOUL before overwrite
cp -n "$PROFILE_DIR/SOUL.md" "$PROFILE_DIR/SOUL.md.default-backup" 2>/dev/null || true

# Render SOUL.md from template
PURPOSE_ESCAPED=$(echo "$MIRROR_PURPOSE" | sed 's/[\/&]/\\&/g')
sed \
  -e "s|{{USER_NAME}}|$USER_NAME|g" \
  -e "s|{{PROFILE_NAME}}|$PROFILE_NAME|g" \
  -e "s|{{MIRROR_PURPOSE}}|$PURPOSE_ESCAPED|g" \
  -e "s|{{VAULT_PATH}}|$VAULT_DIR|g" \
  "$SCRIPT_DIR/SOUL.md" > "$PROFILE_DIR/SOUL.md"

# Copy config.yaml
cp "$SCRIPT_DIR/config.yaml" "$PROFILE_DIR/config.yaml"

# Copy global auth into profile if profile-local doesn't exist
if [[ -f "$HOME/.hermes/auth.json" && ! -f "$PROFILE_DIR/auth.json" ]]; then
  cp "$HOME/.hermes/auth.json" "$PROFILE_DIR/auth.json"
  chmod 600 "$PROFILE_DIR/auth.json"
  echo "Copied global auth into profile."
fi

echo ""
echo "Profile installed at $PROFILE_DIR"
echo ""
echo "Verify:"
echo "  $PROFILE_NAME status --all"
echo ""
echo "Start chatting:"
echo "  $PROFILE_NAME chat"
echo ""
echo "Optional Discord:"
echo "  $SCRIPT_DIR/setup-discord.sh"
