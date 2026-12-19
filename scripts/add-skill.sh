#!/usr/bin/env bash
# Pulls a single named skill from thedivergentai/gd-agentic-skills.
# Usage: bash scripts/add-skill.sh <plugin> <skill-name>
#   <plugin> is godot-core, godot-2d or nakama-hiro (a directory under plugins/).
# After running, add <plugin>/<skill-name> to SOURCED_SKILLS in scripts/update-skills.sh.

set -euo pipefail

REPO="thedivergentai/gd-agentic-skills"
PLUGINS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/plugins"

plugin="${1:-}"
skill="${2:-}"
if [ -z "$plugin" ] || [ -z "$skill" ]; then
  echo "Usage: $0 <plugin> <skill-name>"
  echo "Example: $0 godot-core godot-shaders-advanced"
  exit 1
fi
if [ ! -f "$PLUGINS_DIR/$plugin/.claude-plugin/plugin.json" ]; then
  echo "Error: no plugin '$plugin' under plugins/ (see plugins/)"
  exit 1
fi

# Verify the skill exists before writing anything
gh api "repos/$REPO/contents/skills/$skill" --silent 2>/dev/null || {
  echo "Error: skill '$skill' not found in $REPO"
  exit 1
}

echo "Fetching $skill from $REPO..."
dest="$PLUGINS_DIR/$plugin/skills/$skill"
mkdir -p "$dest"

gh api "repos/$REPO/contents/skills/$skill/SKILL.md" --jq '.content' \
  | base64 -d > "$dest/SKILL.md"

scripts=$(gh api "repos/$REPO/contents/skills/$skill/scripts" \
  --jq '.[].name' 2>/dev/null || true)

if [ -n "$scripts" ]; then
  mkdir -p "$dest/scripts"
  while IFS= read -r script_file; do
    gh api "repos/$REPO/contents/skills/$skill/scripts/$script_file" \
      --jq '.content' | base64 -d > "$dest/scripts/$script_file"
  done <<< "$scripts"
  echo "Fetched SKILL.md + $(echo "$scripts" | wc -l | tr -d ' ') scripts"
else
  echo "Fetched SKILL.md (no scripts directory)"
fi

echo ""
echo "Next: add '$plugin/$skill' to SOURCED_SKILLS in scripts/update-skills.sh"
