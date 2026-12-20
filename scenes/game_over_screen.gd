extends CanvasLayer

func _on_restart_button_pressed():
	get_tree().paused = false

	GlobalVar.reset_run()

	SceneTransition.change_scene("res://scenes/main_menu.tscn")
