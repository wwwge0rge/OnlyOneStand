extends CanvasLayer

@onready var totem = get_parent().get_node("Totem")
@onready var health_label: Label = $TotemHealthLabel
@onready var game_over_screen = get_parent().get_node("GameOverScreen")

func _ready():
	totem.health_changed.connect(update_health_text)
	totem.destroyed.connect(_on_totem_destroyed)

	game_over_screen.visible = false
	update_health_text(totem.current_health, totem.max_health)
	
func update_health_text(current: int, maximum: int):
	health_label.text = "TOTEM INTEGRITY: %d / %d" % [current, maximum]

func _on_totem_destroyed():
	game_over_screen.visible = true
	get_tree().paused = true
