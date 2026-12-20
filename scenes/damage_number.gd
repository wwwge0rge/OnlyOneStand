extends Node2D

@onready var label = $Label

func show_damage(amount: int):
	label.text = str(amount)

	var tween = create_tween()
	tween.tween_property(self, "position:y", position.y - 40, 0.6)
	tween.parallel().tween_property(self, "modulate:a", 0.0, 0.6)

	await tween.finished
	queue_free()	
