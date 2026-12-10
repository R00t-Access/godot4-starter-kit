extends Node

signal score_changed(score: int)
signal lives_changed(lives: int)

const START_LIVES := 3

var score: int = 0
var lives: int = START_LIVES
var flags: Dictionary = {}


func reset() -> void:
	score = 0
	lives = START_LIVES
	flags.clear()
	score_changed.emit(score)
	lives_changed.emit(lives)


func add_score(amount: int) -> void:
	score += amount
	score_changed.emit(score)


func lose_life() -> bool:
	lives = maxi(lives - 1, 0)
	lives_changed.emit(lives)
	return lives == 0


func set_flag(flag: StringName, value: bool = true) -> void:
	flags[flag] = value


func has_flag(flag: StringName) -> bool:
	return flags.get(flag, false)
