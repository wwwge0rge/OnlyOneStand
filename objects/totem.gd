
extends StaticBody2D

signal health_changed(current_health: int, max_health: int)
signal destroyed

@export var max_health: int = 1000
var current_health: int

var is_destroyed: bool = false

func _ready():
	current_health = max_health
	health_changed.emit(current_health, max_health)

func take_damage(amount: int):
	if is_destroyed:
		return

	current_health = max(0, current_health - amount)
	health_changed.emit(current_health, max_health)

	if current_health <= 0:
		is_destroyed = true
		destroyed.emit()
