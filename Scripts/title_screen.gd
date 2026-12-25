extends Control 

@export var speed := 100.0

var direction := Vector2(1,1).normalized()

@onready var doodle = $DoodleDude

func _process(delta: float) -> void:
	doodle.position += direction * speed * delta
	doodle.rotation += 0.75 * delta
		
	var screen_size = get_viewport_rect().size
	var half_size = doodle.texture.get_size() * doodle.scale / 2
	
		
	if doodle.position.x + half_size.x >= screen_size.x: 
		direction.x *= -1
		doodle.position.x = screen_size.x - half_size.x
	elif doodle.position.x - half_size.x <= 0:
		direction.x = 1
		doodle.position.x = half_size.x
	
	if doodle.position.y + half_size.y >= screen_size.y: 
		direction.y *= -1
		doodle.position.y = screen_size.y - half_size.y
	elif doodle.position.y - half_size.y <= 0:
		direction.y = 1
		doodle.position.y = half_size.y

func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/level_1.tscn")
	pass # Replace with function body.


func _on_options_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/options.tscn")
	pass # Replace with function body.


func _on_achievements_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/achievements.tscn")
	pass # Replace with function body.


func _on_start_button_mouse_entered() -> void:
	%"Start Button".text = "> PLAY <"
	pass # Replace with function body.


func _on_start_button_mouse_exited() -> void:
	%"Start Button".text = "PLAY"
	pass # Replace with function body.


func _on_options_button_mouse_entered() -> void:
	%"Options Button".text = "> OPTIONS <"
	pass # Replace with function body.


func _on_options_button_mouse_exited() -> void:
	%"Options Button".text = "OPTIONS"
	pass # Replace with function body.


func _on_achievements_button_mouse_entered() -> void:
	%"Achievements Button".text = "> ACHIEVEMENTS <"
	pass # Replace with function body.


func _on_achievements_button_mouse_exited() -> void:
	%"Achievements Button".text = "ACHIEVEMENTS"
	pass # Replace with function body.
