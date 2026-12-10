# Quick start

1. Open Godot 4.8+, **Import** `project.godot`, press **F5**.
2. Add a level: copy `scenes/gameplay.tscn`, change the platforms, and point `SceneRouter.GAMEPLAY` at it.
3. Change score or lives: edit `scripts/game_state.gd` (`START_LIVES`, `add_score()`).
4. Add an audio bus: add it in the Audio tab, then append its name to `AudioManager.BUSES` in `scripts/audio_manager.gd`. It appears in saved settings automatically; add a slider to `scenes/options.tscn` and bind it in `scripts/ui/options.gd`.
5. Add a screen: create the scene, add a constant in `scripts/scene_router.gd`, call `SceneRouter.go_to(...)`.

Settings are stored at `user://settings.cfg` (Project → Open User Data Folder).
