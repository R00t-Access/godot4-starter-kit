extends Control

signal closed

@onready var _fullscreen: CheckButton = %FullscreenCheck
@onready var _resolution: OptionButton = %ResolutionOption


func _ready() -> void:
	_bind_slider(%MasterSlider, "Master")
	_bind_slider(%SfxSlider, "SFX")
	_bind_slider(%MusicSlider, "Music")
	for res: Vector2i in Settings.RESOLUTIONS:
		_resolution.add_item("%d x %d" % [res.x, res.y])
	_resolution.select(Settings.resolution_index)
	_resolution.disabled = Settings.fullscreen
	_fullscreen.button_pressed = Settings.fullscreen
	_fullscreen.toggled.connect(_on_fullscreen_toggled)
	_resolution.item_selected.connect(_on_resolution_selected)
	%BackButton.pressed.connect(_on_back_pressed)
	%BackButton.grab_focus()


func _bind_slider(slider: HSlider, bus: String) -> void:
	slider.value = AudioManager.get_volume(bus)
	slider.value_changed.connect(func(value: float) -> void: AudioManager.set_volume(bus, value))


func _on_fullscreen_toggled(enabled: bool) -> void:
	Settings.fullscreen = enabled
	_resolution.disabled = enabled
	Settings.apply_display()


func _on_resolution_selected(index: int) -> void:
	Settings.resolution_index = index
	Settings.apply_display()


func _on_back_pressed() -> void:
	Settings.save()
	if get_tree().current_scene == self:
		SceneRouter.to_main_menu()
	else:
		closed.emit()
