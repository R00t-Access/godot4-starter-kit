extends Node

const BUSES: Array[String] = ["Master", "SFX", "Music"]


func set_volume(bus_name: String, linear: float) -> void:
	var index := AudioServer.get_bus_index(bus_name)
	if index < 0:
		return
	var muted := linear <= 0.001
	AudioServer.set_bus_mute(index, muted)
	if not muted:
		AudioServer.set_bus_volume_db(index, linear_to_db(linear))


func get_volume(bus_name: String) -> float:
	var index := AudioServer.get_bus_index(bus_name)
	if index < 0 or AudioServer.is_bus_mute(index):
		return 0.0
	return db_to_linear(AudioServer.get_bus_volume_db(index))


func play_sfx(stream: AudioStream) -> void:
	var player := AudioStreamPlayer.new()
	player.stream = stream
	player.bus = "SFX"
	add_child(player)
	player.finished.connect(player.queue_free)
	player.play()
