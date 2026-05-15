#!/usr/bin/env bash
# Decision Mirror — interactive setup
# Asks what mirror you're building, customizes the vault, optionally installs the Hermes profile.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VAULT_SRC="$SCRIPT_DIR/vault-template"
PROFILE_SRC="$SCRIPT_DIR/hermes-profile-template"

color() { printf "\033[1;36m%s\033[0m\n" "$1"; }
warn()  { printf "\033[1;33m%s\033[0m\n" "$1"; }
err()   { printf "\033[1;31m%s\033[0m\n" "$1" >&2; }
ok()    { printf "\033[1;32m%s\033[0m\n" "$1"; }

# ---------- Prompts ----------

color ""
color "Decision Mirror — Setup"
color "======================="
color ""
echo "This will create a customized vault and (optionally) install a Hermes profile."
echo "All your answers are local to your machine. Nothing is sent anywhere."
echo ""

# Name
read -r -p "Your name (used in the agent's persona): " USER_NAME
USER_NAME=${USER_NAME:-User}

# Profile name (lowercase, hyphens only — Hermes requires this shape)
DEFAULT_PROFILE="decision-mirror"
read -r -p "Hermes profile name [a-z0-9-]+ (default: $DEFAULT_PROFILE): " PROFILE_NAME
PROFILE_NAME=${PROFILE_NAME:-$DEFAULT_PROFILE}
if ! [[ "$PROFILE_NAME" =~ ^[a-z0-9][a-z0-9_-]{0,63}$ ]]; then
  err "Profile name must match [a-z0-9][a-z0-9_-]{0,63}. Got: $PROFILE_NAME"
  exit 1
fi

# Mirror purpose — the big question
echo ""
color "What mirror are you trying to create?"
echo "Examples:"
echo "  - Model how I decide about my restaurant operations"
echo "  - Model how I parent under stress vs. when I'm calm"
echo "  - Model my investment risk tolerance across asset classes"
echo "  - Model how I counsel people in my ministry"
echo "  - Model my creative editing decisions across projects"
echo ""
read -r -p "One sentence describing your mirror: " MIRROR_PURPOSE
MIRROR_PURPOSE=${MIRROR_PURPOSE:-"Model how I make decisions across my life and work."}

# Domains (3-5)
echo ""
color "Name 3-5 primary domains your mirror covers."
echo "These become domain models in the vault. Examples:"
echo "  restaurant-ops, hiring, marketing, christian-leadership, personal-productivity"
echo "  parenting, marriage, faith, work, creative-projects"
echo "  founder-tradeoffs, hiring, fundraising, ai-systems, christian-leadership"
echo ""
echo "Enter as comma-separated. Lowercase kebab-case recommended."
read -r -p "Your domains: " DOMAINS_RAW
DOMAINS_RAW=${DOMAINS_RAW:-"work, faith, family, personal-productivity"}

# Values filter — Christian-Leadership by default, can keep or rename
echo ""
color "Values filter"
echo "Decision Mirror ships with a Christian-Leadership domain model — a values lens that"
echo "treats faith as a real input into decision-making (can override profitable opportunities,"
echo "informs hiring, etc.). Keep this lens, rename it, or leave it out."
echo ""
echo "  1. Keep Christian-Leadership as-is (default)"
echo "  2. Rename it (e.g., to 'values-and-conscience' for a non-Christian framing)"
echo "  3. Leave it out entirely"
read -r -p "Choice [1/2/3] (default: 1): " VALUES_CHOICE
VALUES_CHOICE=${VALUES_CHOICE:-1}

case "$VALUES_CHOICE" in
  1) VALUES_DOMAIN="Christian-Leadership"; VALUES_LABEL="Christian-Leadership" ;;
  2)
    read -r -p "New name for the values lens (kebab-case): " VALUES_RENAME
    VALUES_RENAME=${VALUES_RENAME:-values-and-conscience}
    VALUES_DOMAIN="$VALUES_RENAME"
    VALUES_LABEL=$(echo "$VALUES_RENAME" | sed -e 's/-/ /g' -e 's/\b\(.\)/\u\1/g')
    ;;
  3) VALUES_DOMAIN=""; VALUES_LABEL="" ;;
  *) err "Invalid choice."; exit 1 ;;
esac

# Vault location
DEFAULT_VAULT="$HOME/Decision-Mirror"
echo ""
read -r -p "Where should the vault live? (default: $DEFAULT_VAULT): " VAULT_DIR
VAULT_DIR=${VAULT_DIR:-$DEFAULT_VAULT}
if [[ -d "$VAULT_DIR" ]]; then
  warn "Directory already exists: $VAULT_DIR"
  read -r -p "Overwrite? [y/N]: " OVERWRITE
  if [[ "${OVERWRITE,,}" != "y" ]]; then
    echo "Aborted."
    exit 1
  fi
  rm -rf "$VAULT_DIR"
fi

# Hermes profile creation
echo ""
read -r -p "Create the Hermes profile now? [Y/n]: " CREATE_PROFILE
CREATE_PROFILE=${CREATE_PROFILE:-y}
CREATE_PROFILE=${CREATE_PROFILE,,}

# ---------- Confirm ----------

echo ""
color "Summary"
color "======="
echo "Name:           $USER_NAME"
echo "Profile:        $PROFILE_NAME"
echo "Purpose:        $MIRROR_PURPOSE"
echo "Domains:        $DOMAINS_RAW"
echo "Values lens:    ${VALUES_DOMAIN:-(none)}"
echo "Vault:          $VAULT_DIR"
echo "Create profile: $CREATE_PROFILE"
echo ""
read -r -p "Proceed? [Y/n]: " CONFIRM
CONFIRM=${CONFIRM:-y}
if [[ "${CONFIRM,,}" != "y" ]]; then
  echo "Aborted."
  exit 0
fi

# ---------- Build the vault ----------

color ""
color "Building vault..."

cp -r "$VAULT_SRC" "$VAULT_DIR"

# Substitute placeholders in every .md
TODAY=$(date +%Y-%m-%d)
DOMAINS_ESCAPED=$(echo "$DOMAINS_RAW" | sed 's/[\/&]/\\&/g')
PURPOSE_ESCAPED=$(echo "$MIRROR_PURPOSE" | sed 's/[\/&]/\\&/g')

find "$VAULT_DIR" -name "*.md" -type f | while read -r f; do
  sed -i \
    -e "s|{{USER_NAME}}|$USER_NAME|g" \
    -e "s|{{PROFILE_NAME}}|$PROFILE_NAME|g" \
    -e "s|{{MIRROR_PURPOSE}}|$PURPOSE_ESCAPED|g" \
    -e "s|{{DOMAINS}}|$DOMAINS_ESCAPED|g" \
    -e "s|{{VAULT_PATH}}|$VAULT_DIR|g" \
    -e "s|{{TODAY}}|$TODAY|g" \
    -e "s|{{VALUES_DOMAIN}}|$VALUES_DOMAIN|g" \
    -e "s|{{VALUES_LABEL}}|$VALUES_LABEL|g" \
    "$f"
done

# Remove the values domain model if user chose to leave it out
if [[ -z "$VALUES_DOMAIN" ]]; then
  rm -f "$VAULT_DIR/02-Domain-Models/Christian-Leadership.md"
  # Strip references to it from HOME.md and DECISION_PROFILE.md
  sed -i '/Christian-Leadership/d' "$VAULT_DIR/HOME.md" 2>/dev/null || true
  sed -i '/Christian Worldview/,+1d' "$VAULT_DIR/DECISION_PROFILE.md" 2>/dev/null || true
elif [[ "$VALUES_DOMAIN" != "Christian-Leadership" ]]; then
  # Rename the file
  mv "$VAULT_DIR/02-Domain-Models/Christian-Leadership.md" "$VAULT_DIR/02-Domain-Models/${VALUES_DOMAIN}.md"
  # Update references in all markdown files
  find "$VAULT_DIR" -name "*.md" -type f -exec sed -i "s|Christian-Leadership|$VALUES_DOMAIN|g; s|Christian Leadership|$VALUES_LABEL|g" {} \;
fi

ok "Vault created at $VAULT_DIR"

# Make open-obsidian.sh executable
chmod +x "$VAULT_DIR/open-obsidian.sh" 2>/dev/null || true

# ---------- Install Hermes profile ----------

if [[ "$CREATE_PROFILE" == "y" ]]; then
  color ""
  color "Installing Hermes profile..."

  if ! command -v hermes >/dev/null 2>&1; then
    err "hermes CLI not found on PATH. Install Hermes first: https://github.com/NousResearch/hermes-agent"
    err "Vault was created. You can install the profile later with: $PROFILE_SRC/install.sh"
    exit 1
  fi

  # Create the profile
  if hermes profile list 2>&1 | grep -q " $PROFILE_NAME "; then
    warn "Profile $PROFILE_NAME already exists. Skipping create."
  else
    hermes profile create "$PROFILE_NAME"
    hermes profile alias "$PROFILE_NAME" 2>/dev/null || true
  fi

  PROFILE_DIR="$HOME/.hermes/profiles/$PROFILE_NAME"

  # Back up default SOUL
  cp -n "$PROFILE_DIR/SOUL.md" "$PROFILE_DIR/SOUL.md.default-backup" 2>/dev/null || true

  # Generate profile SOUL from template with substitutions
  sed \
    -e "s|{{USER_NAME}}|$USER_NAME|g" \
    -e "s|{{PROFILE_NAME}}|$PROFILE_NAME|g" \
    -e "s|{{MIRROR_PURPOSE}}|$PURPOSE_ESCAPED|g" \
    -e "s|{{VAULT_PATH}}|$VAULT_DIR|g" \
    -e "s|{{VALUES_DOMAIN}}|$VALUES_DOMAIN|g" \
    -e "s|{{VALUES_LABEL}}|$VALUES_LABEL|g" \
    "$PROFILE_SRC/SOUL.md" > "$PROFILE_DIR/SOUL.md"

  # Copy config.yaml
  cp "$PROFILE_SRC/config.yaml" "$PROFILE_DIR/config.yaml"

  # Copy global auth if profile-local doesn't exist
  if [[ -f "$HOME/.hermes/auth.json" && ! -f "$PROFILE_DIR/auth.json" ]]; then
    cp "$HOME/.hermes/auth.json" "$PROFILE_DIR/auth.json"
    chmod 600 "$PROFILE_DIR/auth.json"
    ok "Copied global auth into profile."
  fi

  ok "Profile installed at $PROFILE_DIR"
fi

# ---------- Final instructions ----------

color ""
color "Done."
color ""
echo "Vault:       $VAULT_DIR"
if [[ "$CREATE_PROFILE" == "y" ]]; then
  echo "Profile:     $HOME/.hermes/profiles/$PROFILE_NAME"
  echo ""
  echo "Next:"
  echo "  $PROFILE_NAME status --all      # verify"
  echo "  $PROFILE_NAME chat              # start chatting"
  echo ""
  echo "Inside chat, try:"
  echo "  /start-session                  # first scored prediction round"
  echo "  /capture <any thought>          # log a real decision"
  echo ""
  echo "Optional — Discord setup:"
  echo "  $PROFILE_SRC/setup-discord.sh"
else
  echo ""
  echo "Next: install the Hermes profile when ready:"
  echo "  $PROFILE_SRC/install.sh --vault $VAULT_DIR --profile $PROFILE_NAME"
fi
echo ""
