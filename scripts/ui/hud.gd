extends CanvasLayer

@onready var _score: Label = %ScoreLabel
@onready var _lives: Label = %LivesLabel


func _ready() -> void:
	GameState.score_changed.connect(_set_score)
	GameState.lives_changed.connect(_set_lives)
	_set_score(GameState.score)
	_set_lives(GameState.lives)


func _set_score(value: int) -> void:
	_score.text = "Score: %d" % value


func _set_lives(value: int) -> void:
	_lives.text = "Lives: %d" % value
