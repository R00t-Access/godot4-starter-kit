# Godot 4 Starter Kit (Lite)

A small, clean project template for starting a 2D game in **Godot 4.8+**: menus, options, pause, game-over loop, and a playable sample scene.

> Not affiliated with or endorsed by the Godot Foundation.

## What's included

- Screen flow: Main menu → Options → Gameplay → Game over → back to menu
- Autoloads: `GameState` (score, lives, flags), `AudioManager` (Master/SFX/Music bus volumes), `SceneRouter` (scene change helper)
- Options menu: volume sliders, fullscreen toggle, resolution dropdown, saved to `user://settings.cfg`
- Pause menu (`pause` action): resume / options / quit to menu
- Sample scene: `CharacterBody2D` player (move + jump), `Camera2D`, `StaticBody2D` platforms, `Area2D` pickups that add score
- Placeholder art only: generated PNGs and `ColorRect` primitives. No third-party assets.

## Open it

1. Install Godot 4.8 or newer (standard build, GDScript).
2. Project Manager → **Import** → select `project.godot`.
3. Press **F5**. The first open imports the placeholder PNGs.

## Project settings overview

| Setting | Value |
|---|---|
| Features | `4.8`, Forward Plus |
| Main scene | `res://scenes/main_menu.tscn` |
| Viewport | 1280×720, stretch mode `canvas_items` |
| Autoloads | `GameState`, `AudioManager`, `SceneRouter` |
| Audio buses | Master, SFX, Music (`default_bus_layout.tres`) |
| Physics layers | 1 `world`, 2 `player` |

## Input map

| Action | Keys |
|---|---|
| `move_left` / `move_right` | A / D, Left / Right |
| `move_up` / `move_down` | W / S, Up / Down |
| `jump` | Space |
| `interact` | E |
| `pause` | Escape |

## Folder map

```
assets/            placeholder PNGs
scenes/            main_menu, options, gameplay, game_over, hud, pause_menu
scripts/           autoloads, settings, player, pickup, gameplay
scripts/ui/        menu and HUD scripts
default_bus_layout.tres
project.godot
```

## Pro edition

> RootBench **Lite** (free, MIT). Browse other RootBench products on the [RootBench store](https://rootbench.gumroad.com/).

Adds a reusable component library (state machine, event bus, object pool, JSON save system, scene fade transitions), a richer sample game, and Linux/Windows export presets.

## License

MIT, see `LICENSE`.
