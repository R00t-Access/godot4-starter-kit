extends Control


func _ready() -> void:
	%StartButton.pressed.connect(SceneRouter.start_game)
	%OptionsButton.pressed.connect(SceneRouter.go_to.bind(SceneRouter.OPTIONS))
	%QuitButton.pressed.connect(get_tree().quit)
	%StartButton.grab_focus()
