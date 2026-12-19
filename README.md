# snackpackgames-claude-plugins

Claude Code marketplace with Godot 4, Nakama, and Hiro skills for Snack Pack Games projects.

| Plugin | Skills | For |
|---|---|---|
| `godot-core` | 31 | Any Godot 4 project: GDScript, signals, resources, UI, animation, audio, testing, exports, multiplayer networking |
| `godot-2d` | 9 | 2D projects: 2D physics, CharacterBody2D, tilemaps, 2D animation and navigation, 2D genre guides |
| `nakama-hiro` | 3 | Projects with a Nakama backend or the Hiro framework |
| `snackpackgames-claude-plugins` | 43 | All of the above in one plugin. Kept so existing installs and settings keep working |

Install only the plugins a project needs: fewer skill descriptions in every session leaves Claude more context for the work. Install either the domain plugins or `snackpackgames-claude-plugins`, not both, or every skill is loaded twice.

## Installation

### Step 1 — Register the marketplace (once per machine)

In Claude Code:

```
/plugin marketplace add snackpackgames/snackpackgames-claude-plugins
```

### Step 2 — Install plugins (once per project)

```
/plugin install godot-core@snackpackgames
/plugin install godot-2d@snackpackgames      # 2D projects
/plugin install nakama-hiro@snackpackgames   # Nakama / Hiro projects
```

Or, in a repo's `.claude/settings.json`:

```json
"enabledPlugins": {
  "godot-core@snackpackgames": true,
  "godot-2d@snackpackgames": true
}
```

## Skills

### Sourced from [gd-agentic-skills](https://github.com/thedivergentai/gd-agentic-skills) (40 skills)

| Skill | Plugin | Domain |
|---|---|---|
| `godot-2d-animation` | godot-2d | AnimatedSprite2D, sprite frames, cutout animation |
| `godot-2d-physics` | godot-2d | Collision layers, Area2D, raycasting |
| `godot-ability-system` | godot-core | Cooldowns, combo systems, skill trees |
| `godot-adapt-single-to-multiplayer` | godot-core | Multiplayer conversion patterns |
| `godot-animation-player` | godot-core | AnimationPlayer tracks, RESET, root motion |
| `godot-animation-tree-mastery` | godot-core | AnimationTree, BlendSpace2D, state machines |
| `godot-audio-systems` | godot-core | AudioBus, positional audio, music crossfade |
| `godot-autoload-architecture` | godot-core | Singleton pattern, signal buses |
| `godot-camera-systems` | godot-core | Camera follow, shake, deadzone |
| `godot-characterbody-2d` | godot-2d | Player movement, coyote time, move_and_slide |
| `godot-combat-system` | godot-core | Hitbox/hurtbox, DamageData, health components |
| `godot-composition` | godot-core | Component-based entity design |
| `godot-export-builds` | godot-core | Multi-platform exports, CI/CD |
| `godot-gdscript-mastery` | godot-core | Static typing, style guide, performance patterns |
| `godot-genre-action-rpg` | godot-2d | Stats, combat, loot, itemization |
| `godot-genre-card-game` | godot-2d | Card data, deck management, hand layout |
| `godot-genre-metroidvania` | godot-2d | Map traversal, warp zones, unlock gates |
| `godot-genre-platformer` | godot-2d | Coyote time, jump buffering, game feel |
| `godot-input-handling` | godot-core | InputMap, controller support, rebinding |
| `godot-inventory-system` | godot-core | Slot-based inventory, equipment, drag-drop UI |
| `godot-mcp-scene-builder` | godot-core | Programmatic scene creation via MCP tools |
| `godot-mcp-setup` | godot-core | Godot MCP server installation and config |
| `godot-multiplayer-networking` | godot-core | MultiplayerSynchronizer, RPC, peer connections |
| `godot-navigation-pathfinding` | godot-2d | NavigationAgent2D, avoidance, path updates |
| `godot-particles` | godot-core | GPUParticles2D, VFX, sub-emitters |
| `godot-performance-optimization` | godot-core | Profiling, object pooling, draw calls |
| `godot-platform-desktop` | godot-core | Windows/Linux/macOS settings, Steam |
| `godot-procedural-generation` | godot-core | Procedural level layout, dungeon generation |
| `godot-raycasting-queries` | godot-core | Raycast, ShapeCast, DirectSpaceState queries |
| `godot-resource-data-patterns` | godot-core | Resource/.tres data-first design |
| `godot-rpg-stats` | godot-core | Stat systems, modifiers, derived stats |
| `godot-save-load-systems` | godot-core | Save/load, versioned persistence |
| `godot-shaders-basics` | godot-core | GLSL shaders, canvas_item, visual effects |
| `godot-signal-architecture` | godot-core | Signal-up/call-down, event buses |
| `godot-state-machine-advanced` | godot-core | Hierarchical FSM, pushdown automata |
| `godot-testing-patterns` | godot-core | GUT tests, async testing, watch_signals |
| `godot-tilemap-mastery` | godot-2d | TileMap, room grids, level scenes |
| `godot-tweening` | godot-core | Tween animations, UI transitions |
| `godot-ui-containers` | godot-core | Container layouts, responsive UI |
| `godot-ui-theming` | godot-core | Theme resources, StyleBox, fonts |

### Custom skills (3 skills)

| Skill | Plugin | Domain |
|---|---|---|
| `hiro-framework` | nakama-hiro | Hiro economy, inventory, energy, Go hooks |
| `nakama-server-modules` | nakama-hiro | Nakama JS RPCs, auth hooks, storage, wallet |
| `nakama-multiplayer` | nakama-hiro | Authoritative matches, parties, matchmaker |

## Updating sourced skills

When `thedivergentai/gd-agentic-skills` publishes updates:

```bash
bash scripts/update-skills.sh
git diff                          # review changes
git add -p && git commit -m "chore: update sourced skills from gd-agentic-skills"
git push
```

To add a new skill from gd-agentic-skills:

```bash
bash scripts/add-skill.sh godot-core godot-some-new-skill   # <plugin> <skill>
# then add godot-core/godot-some-new-skill to SOURCED_SKILLS in scripts/update-skills.sh
```

## Layout

Each plugin keeps its skills in `plugins/<plugin>/skills/<skill>/`. The root plugin (`snackpackgames-claude-plugins`) lists those three directories in its `plugin.json`, so it serves the same files. Validate after changes with `claude plugin validate .` and `claude plugin validate plugins/<plugin>`.
