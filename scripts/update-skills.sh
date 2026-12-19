#!/usr/bin/env bash
# Fetches the latest SKILL.md, scripts/, and references/ for every sourced skill from
# thedivergentai/gd-agentic-skills. Requires `gh` CLI authenticated.
# Each entry is <plugin>/<skill>: the skill lives at plugins/<plugin>/skills/<skill>.
# Usage: bash scripts/update-skills.sh
# After running, review with: git diff

set -euo pipefail

REPO="thedivergentai/gd-agentic-skills"
PLUGINS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/plugins"

SOURCED_SKILLS=(
  godot-2d/godot-2d-animation
  godot-2d/godot-2d-physics
  godot-2d/godot-characterbody-2d
  godot-2d/godot-genre-action-rpg
  godot-2d/godot-genre-card-game
  godot-2d/godot-genre-metroidvania
  godot-2d/godot-genre-platformer
  godot-2d/godot-navigation-pathfinding
  godot-2d/godot-tilemap-mastery
  godot-core/godot-ability-system
  godot-core/godot-adapt-single-to-multiplayer
  godot-core/godot-animation-player
  godot-core/godot-animation-tree-mastery
  godot-core/godot-audio-systems
  godot-core/godot-autoload-architecture
  godot-core/godot-camera-systems
  godot-core/godot-combat-system
  godot-core/godot-composition
  godot-core/godot-export-builds
  godot-core/godot-gdscript-mastery
  godot-core/godot-input-handling
  godot-core/godot-inventory-system
  godot-core/godot-mcp-scene-builder
  godot-core/godot-mcp-setup
  godot-core/godot-multiplayer-networking
  godot-core/godot-particles
  godot-core/godot-performance-optimization
  godot-core/godot-platform-desktop
  godot-core/godot-procedural-generation
  godot-core/godot-raycasting-queries
  godot-core/godot-resource-data-patterns
  godot-core/godot-rpg-stats
  godot-core/godot-save-load-systems
  godot-core/godot-shaders-basics
  godot-core/godot-signal-architecture
  godot-core/godot-state-machine-advanced
  godot-core/godot-testing-patterns
  godot-core/godot-tweening
  godot-core/godot-ui-containers
  godot-core/godot-ui-theming
)

# Fetches one flat subdirectory (scripts/, references/) if it exists upstream.
# Clears the local copy first so files renamed or dropped upstream don't linger.
fetch_subdir() {
  local skill="$1"
  local subdir="$2"
  local dest="$3/$subdir"

  local entries
  entries=$(gh api "repos/$REPO/contents/skills/$skill/$subdir" \
    --jq '.[] | select(.type == "file") | .name' 2>/dev/null || true)

  [ -z "$entries" ] && return 0

  mkdir -p "$dest"
  find "$dest" -maxdepth 1 -type f -delete

  while IFS= read -r entry; do
    gh api "repos/$REPO/contents/skills/$skill/$subdir/$entry" \
      --jq '.content' | base64 -d > "$dest/$entry"
  done <<< "$entries"
}

fetch_skill() {
  local plugin="${1%%/*}"
  local skill="${1#*/}"
  local dest="$PLUGINS_DIR/$plugin/skills/$skill"
  echo "  updating $skill..."
  mkdir -p "$dest"

  # Fetch SKILL.md through a temp file so a failed request can't truncate the
  # existing skill to zero bytes.
  local staged
  staged=$(mktemp)
  if ! gh api "repos/$REPO/contents/skills/$skill/SKILL.md" --jq '.content' \
    | base64 -d > "$staged" || [ ! -s "$staged" ]; then
    rm -f "$staged"
    echo "    WARNING: could not fetch SKILL.md, leaving $skill unchanged" >&2
    return 0
  fi
  mv "$staged" "$dest/SKILL.md"

  fetch_subdir "$skill" scripts "$dest"
  fetch_subdir "$skill" references "$dest"
}

echo "Fetching ${#SOURCED_SKILLS[@]} skills from $REPO..."
for skill in "${SOURCED_SKILLS[@]}"; do
  fetch_skill "$skill"
done

echo ""
echo "Done. Review with: git diff"
echo "Commit with: git add -p && git commit -m 'chore: update sourced skills from gd-agentic-skills'"
