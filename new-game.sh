#!/usr/bin/env bash
# Spin up a complete new game repo from the template — one command.
#
#   ./new-game.sh racing-game
#
# Does four things:
#   1. Creates ej-builds/<name> from the game-template (public) and clones it
#   2. Enables GitHub Pages (workflow source) using YOUR gh credentials
#      (this is the step the workflow can't do for itself)
#   3. Kicks the first deploy
#   4. Tells you the live URL
set -euo pipefail

NAME="${1:?Usage: ./new-game.sh <game-name>   e.g. ./new-game.sh racing-game}"
OWNER="ej-builds"

echo "Creating $OWNER/$NAME from template..."
gh repo create "$OWNER/$NAME" --public --template "$OWNER/game-template" --clone

echo "Enabling GitHub Pages..."
gh api "repos/$OWNER/$NAME/pages" -X POST -f build_type=workflow >/dev/null 2>&1 \
  || echo "  (Pages already enabled — fine)"

# The repo-creation push may have run (and failed) before Pages existed.
# Kick the deploy now that Pages is on. If the workflow isn't registered
# yet, no problem — the first real push will deploy anyway.
echo "Starting first deploy..."
sleep 5
gh workflow run deploy.yml -R "$OWNER/$NAME" >/dev/null 2>&1 \
  || echo "  (Couldn't trigger yet — your first push will deploy it)"

echo ""
echo "Done. Live shortly at: https://$OWNER.github.io/$NAME/"
echo "Next:  cd $NAME && claude"
