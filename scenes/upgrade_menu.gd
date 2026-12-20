extends CanvasLayer

@onready var TotemAnim = get_tree().current_scene.get_node("Totem/AnimatedSprite2D")
@onready var SamuraiAnim = get_tree().current_scene.get_node("Samurai/AnimatedSprite2D")

func _ready() -> void:
	hide()
	process_mode = 3

func open_menu():
	show()
	get_tree().paused = true

func choose_upgrade():
	hide()
	TotemAnim.show()
	TotemAnim.play("default")
	await TotemAnim.animation_finished
	TotemAnim.hide()
	
	get_tree().current_scene.get_node("Samurai").isRewinding = true
	SamuraiAnim.play_backwards("death")
	await SamuraiAnim.animation_finished
	
	get_tree().paused = false
	GlobalVar.PlayerCurrentHealth = GlobalVar.PlayerMaxHealth
	SceneTransition.change_scene("res://scenes/main_scene.tscn")
func attack():
	GlobalVar.PlayerBaseDamage = roundi(GlobalVar.PlayerBaseDamage*1.25)
	choose_upgrade()

func health():
	GlobalVar.PlayerMaxHealth = roundi(GlobalVar.PlayerMaxHealth * 1.25)
	choose_upgrade()
	
func crit():
	GlobalVar.PlayerCritRate += 0.10
	GlobalVar.PlayerCritDamage += 0.25
	choose_upgrade()


func _on_attack_upgrade_pressed() -> void:
	attack()

func _on_health_upgrade_pressed() -> void:
	health()

func _on_crit_upgrade_pressed() -> void:
	crit()
