extends CanvasLayer

func _on_resume_button_pressed() -> void:
	visible = false

func _on_quit_button_pressed() -> void:
	get_tree().change_scene_to_file("res://packed/scenes/main_menu.tscn")
