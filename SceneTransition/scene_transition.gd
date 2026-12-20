extends CanvasLayer

@onready var fade = $Fade

func _ready():
	fade.color.a = 0

func change_scene(target):
	fade.color.a = 0

	var tween = create_tween()
	tween.tween_property(fade, "color:a", 1.0, 0.5)

	await tween.finished

	get_tree().change_scene_to_file(target)

	await get_tree().process_frame

	var tween2 = create_tween()
	tween2.tween_property(fade, "color:a", 0.0, 0.5)
