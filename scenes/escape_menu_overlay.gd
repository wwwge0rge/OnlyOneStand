extends CanvasLayer

func _ready() -> void:
	hide()
	process_mode = 3

func _input(event):
	if event.is_action_pressed("ui_cancel"):
		if visible:
			hide()
			get_tree().paused = false
		else:
			show()
			get_tree().paused = true


func _on_continue_button_pressed() -> void:
	hide()
	get_tree().paused = false


func _on_settings_button_pressed() -> void:
	get_tree().paused = false
	SceneTransition.change_scene("res://scenes/main_menu.tscn")


func _on_main_menu_button_pressed() -> void:
	hide()
	get_tree().paused = false
	SceneTransition.change_scene("res://scenes/main_menu.tscn")

func _on_quit_button_pressed() -> void:
	get_tree().quit()
