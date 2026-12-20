extends CanvasLayer

@onready var title = $Panel/VBoxContainer/Title
@onready var message = $Panel/VBoxContainer/Message

func _ready():
	visible = false

	var wave_manager = get_parent().get_node("WaveManager")
	wave_manager.all_waves_completed.connect(show_ending)

func show_ending():
	visible = true
	title.text = "YOU SURVIVED!"
	message.text = "The night is over.\nYou have survived all 10 waves.\nThank you very much for playing our game\n"

func _on_continue_button_pressed():
	SceneTransition.change_scene("res://scenes/main_menu.tscn")
