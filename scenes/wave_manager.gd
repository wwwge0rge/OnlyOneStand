
extends Node

signal wave_started(wave_number: int)
signal wave_completed(wave_number: int)
signal enemies_remaining_changed(amount: int)
signal all_waves_completed

@export_group("Enemy Scenes")
@export var basic_enemy: PackedScene
@export var fast_enemy: PackedScene
@export var heavy_enemy: PackedScene

@export_group("Timing")
@export var spawn_delay: float = 0.8
@export var intermission: float = 3.0

@onready var spawn_container: Node2D = get_parent().get_node("Enemies")
@onready var spawn_points: Node2D = get_parent().get_node("SpawnPoints")

var current_wave: int = 0
var alive_enemies: int = 0
var game_running: bool = false


func _ready():
	start_game.call_deferred()


func start_game():
	if game_running:
		return

	game_running = true

	while current_wave < 10:
		current_wave += 1

		print("Starting Wave ", current_wave)
		wave_started.emit(current_wave)

		var composition = get_wave_composition(current_wave)

		for i in range(composition["basic"]):
			spawn_enemy(basic_enemy)
			await get_tree().create_timer(spawn_delay).timeout

		for i in range(composition["fast"]):
			spawn_enemy(fast_enemy)
			await get_tree().create_timer(spawn_delay).timeout

		for i in range(composition["heavy"]):
			spawn_enemy(heavy_enemy)
			await get_tree().create_timer(spawn_delay).timeout

		# Wait until all enemies are dead.
		while alive_enemies > 0:
			await get_tree().create_timer(0.25).timeout

		print("Wave ", current_wave, " completed!")
		wave_completed.emit(current_wave)

		if current_wave < 10:
			await get_tree().create_timer(intermission).timeout

	game_running = false
	print("YOU SURVIVED THE NIGHT!")
	all_waves_completed.emit()


func get_wave_composition(wave: int) -> Dictionary:
	match wave:
		1: return {"basic": 3, "fast": 0, "heavy": 0}
		2: return {"basic": 4, "fast": 0, "heavy": 0}
		3: return {"basic": 4, "fast": 1, "heavy": 0}
		4: return {"basic": 5, "fast": 2, "heavy": 0}
		5: return {"basic": 6, "fast": 2, "heavy": 1}
		6: return {"basic": 7, "fast": 3, "heavy": 1}
		7: return {"basic": 8, "fast": 3, "heavy": 2}
		8: return {"basic": 9, "fast": 4, "heavy": 2}
		9: return {"basic": 10, "fast": 5, "heavy": 3}
		10: return {"basic": 12, "fast": 6, "heavy": 4}

	return {"basic": 0, "fast": 0, "heavy": 0}


func spawn_enemy(enemy_scene: PackedScene):
	if enemy_scene == null:
		push_error("An enemy scene has not been assigned!")
		return

	var points = spawn_points.get_children()

	if points.is_empty():
		push_error("No spawn points found!")
		return

	var enemy = enemy_scene.instantiate()

	var chosen_point = points.pick_random()

	spawn_container.add_child(enemy)
	enemy.global_position = chosen_point.global_position

	alive_enemies += 1
	enemies_remaining_changed.emit(alive_enemies)

	enemy.tree_exited.connect(_on_enemy_removed)


func _on_enemy_removed():
	alive_enemies = max(0, alive_enemies - 1)
	enemies_remaining_changed.emit(alive_enemies)
