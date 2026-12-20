
extends CanvasLayer

@onready var wave_label: Label = $WaveLabel

var announcement_tween: Tween

func _ready():
	wave_label.visible = false
	wave_label.modulate.a = 0

	var wave_manager = get_parent().get_node("WaveManager")
	wave_manager.wave_started.connect(show_wave)

func show_wave(wave_number: int):
	if announcement_tween and announcement_tween.is_running():
		announcement_tween.kill()

	wave_label.text = "WAVE %d" % wave_number
	wave_label.visible = true
	wave_label.modulate.a = 0

	announcement_tween = create_tween()
	announcement_tween.tween_property(
		wave_label, "modulate:a", 1.0, 0.4
	)
	announcement_tween.tween_interval(1.5)
	announcement_tween.tween_property(
		wave_label, "modulate:a", 0.0, 0.5
	)

	await announcement_tween.finished
	wave_label.visible = false
