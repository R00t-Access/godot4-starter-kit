extends Control


func _ready() -> void:
	%ScoreLabel.text = "Final score: %d" % GameState.score
	%RetryButton.pressed.connect(SceneRouter.start_game)
	%MenuButton.pressed.connect(SceneRouter.to_main_menu)
	%RetryButton.grab_focus()
