extends Node

const MAIN_MENU := "res://scenes/main_menu.tscn"
const OPTIONS := "res://scenes/options.tscn"
const GAMEPLAY := "res://scenes/gameplay.tscn"
const GAME_OVER := "res://scenes/game_over.tscn"


func _ready() -> void:
	Settings.load_and_apply()


func go_to(path: String) -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(path)


func start_game() -> void:
	GameState.reset()
	go_to(GAMEPLAY)


func to_main_menu() -> void:
	go_to(MAIN_MENU)


func to_game_over() -> void:
	go_to(GAME_OVER)
