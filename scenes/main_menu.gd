extends Control

func _on_play_button_pressed() -> void:
	SceneTransition.change_scene("res://scenes/main_scene.tscn")

func _on_settings_button_pressed() -> void:
	pass # Replace with function body.


func _on_quit_button_pressed() -> void:
	get_tree().quit()
