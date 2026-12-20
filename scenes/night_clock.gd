
extends CanvasLayer

@export var seconds_per_wave: float = 120.0

@onready var time_label: Label = $TimeLabel
@onready var wave_manager = get_parent().get_node("WaveManager")

var current_wave: int = 0
var completed_waves: int = 0
var elapsed_time: float = 0.0
var clock_running: bool = false


func _ready():
	time_label.text = "12:00 AM"

	wave_manager.wave_started.connect(_on_wave_started)
	wave_manager.wave_completed.connect(_on_wave_completed)


func _process(delta):
	if not clock_running:
		return

	elapsed_time += delta

	update_clock()


func _on_wave_started(wave_number: int):
	current_wave = wave_number
	elapsed_time = 0.0
	clock_running = true


func _on_wave_completed(wave_number: int):
	completed_waves = wave_number
	clock_running = false
	elapsed_time = 0.0

	update_clock()


func update_clock():
	var wave_progress = clampf(
		elapsed_time / seconds_per_wave,
		0.0,
		1.0
	)

	var total_minutes = (
		completed_waves * 36.0
		+ wave_progress * 36.0
	)

	total_minutes = minf(total_minutes, 360.0)

	var hours_24 = int(total_minutes / 60.0)
	var minutes = int(total_minutes) % 60

	var hours_12 = hours_24 % 12

	if hours_12 == 0:
		hours_12 = 12

	var period = "AM" if hours_24 < 12 else "PM"

	time_label.text = "%02d:%02d %s" % [
		hours_12,
		minutes,
		period
	]
