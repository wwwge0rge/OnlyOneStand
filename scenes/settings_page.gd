extends Node

const SETTINGS_PATH = "user://settings.cfg"

var master_volume: float = 100.0
var music_volume: float = 80.0
var sfx_volume: float = 100.0
var fullscreen: bool = false

func _ready():
	load_settings()
	apply_settings()

func load_settings():
	var config = ConfigFile.new()
	var error = config.load(SETTINGS_PATH)

	if error == OK:
		master_volume = config.get_value("audio", "master", 100.0)
		music_volume = config.get_value("audio", "music", 80.0)
		sfx_volume = config.get_value("audio", "sfx", 100.0)
		fullscreen = config.get_value("display", "fullscreen", false)

func save_settings():
	var config = ConfigFile.new()

	config.set_value("audio", "master", master_volume)
	config.set_value("audio", "music", music_volume)
	config.set_value("audio", "sfx", sfx_volume)
	config.set_value("display", "fullscreen", fullscreen)

	config.save(SETTINGS_PATH)

func apply_settings():
	set_bus_volume("Master", master_volume)
	set_bus_volume("Music", music_volume)
	set_bus_volume("SFX", sfx_volume)

	if fullscreen:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)

func set_bus_volume(bus_name: String, value: float):
	var bus_index = AudioServer.get_bus_index(bus_name)

	if bus_index == -1:
		push_warning("Audio bus not found: " + bus_name)
		return

	var normalized = value / 100.0

	AudioServer.set_bus_mute(bus_index, value <= 0)

	if value > 0:
		AudioServer.set_bus_volume_db(bus_index, linear_to_db(normalized))
