class_name Settings
extends RefCounted

const PATH := "user://settings.cfg"
const RESOLUTIONS := [Vector2i(1280, 720), Vector2i(1600, 900), Vector2i(1920, 1080)]

static var fullscreen: bool = false
static var resolution_index: int = 0


static func load_and_apply() -> void:
	var config := ConfigFile.new()
	config.load(PATH)
	for bus in AudioManager.BUSES:
		AudioManager.set_volume(bus, config.get_value("audio", bus, 1.0))
	fullscreen = config.get_value("display", "fullscreen", false)
	resolution_index = config.get_value("display", "resolution_index", 0)
	apply_display()


static func save() -> void:
	var config := ConfigFile.new()
	for bus in AudioManager.BUSES:
		config.set_value("audio", bus, AudioManager.get_volume(bus))
	config.set_value("display", "fullscreen", fullscreen)
	config.set_value("display", "resolution_index", resolution_index)
	config.save(PATH)


static func apply_display() -> void:
	if fullscreen:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		return
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	var size: Vector2i = RESOLUTIONS[clampi(resolution_index, 0, RESOLUTIONS.size() - 1)]
	DisplayServer.window_set_size(size)
	var screen := DisplayServer.window_get_current_screen()
	var origin := DisplayServer.screen_get_position(screen)
	DisplayServer.window_set_position(origin + (DisplayServer.screen_get_size(screen) - size) / 2)
