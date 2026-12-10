extends CanvasLayer

const OPTIONS_SCENE := preload("res://scenes/options.tscn")

var _options: Control

@onready var _panel: Control = %Panel


func _ready() -> void:
	%ResumeButton.pressed.connect(_set_open.bind(false))
	%OptionsButton.pressed.connect(_open_options)
	%QuitButton.pressed.connect(SceneRouter.to_main_menu)


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("pause"):
		return
	get_viewport().set_input_as_handled()
	if _options:
		_close_options()
	else:
		_set_open(not visible)


func _set_open(open: bool) -> void:
	visible = open
	get_tree().paused = open
	if open:
		%ResumeButton.grab_focus()


func _open_options() -> void:
	_options = OPTIONS_SCENE.instantiate()
	_options.closed.connect(_close_options)
	_panel.hide()
	add_child(_options)


func _close_options() -> void:
	_options.queue_free()
	_options = null
	_panel.show()
	%ResumeButton.grab_focus()
