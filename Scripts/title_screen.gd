extends Control


func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/level_1.tscn")
	pass # Replace with function body.


func _on_options_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/options.tscn")
	pass # Replace with function body.


func _on_achievements_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/achievements.tscn")
	pass # Replace with function body.
