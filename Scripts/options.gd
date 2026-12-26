extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$DriftSpeedSlider.value = GameSettings.drift_speed
	$SpinSpeedSlider.value = GameSettings.spin_speed
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_drift_speed_slider_value_changed(value: float) -> void:
	GameSettings.drift_speed = value
	GameSettings.save_settings()
	pass # Replace with function body.


func _on_spin_speed_slider_value_changed(value: float) -> void:
	GameSettings.spin_speed = value
	GameSettings.save_settings()
	pass # Replace with function body.


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/title_screen.tscn")
	pass # Replace with function body.
