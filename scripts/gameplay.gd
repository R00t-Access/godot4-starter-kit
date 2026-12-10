extends Node2D

@export var kill_y: float = 800.0

@onready var _player: CharacterBody2D = $Player
@onready var _spawn: Vector2 = _player.position


func _physics_process(_delta: float) -> void:
	if _player.position.y <= kill_y:
		return
	if GameState.lose_life():
		set_physics_process(false)
		SceneRouter.to_game_over()
	else:
		_player.position = _spawn
		_player.velocity = Vector2.ZERO
