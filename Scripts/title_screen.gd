extends Control 

var direction := Vector2(1,1).normalized()

@onready var doodle = $DoodleDude

func _ready():
	doodle.texture = SkinManager.get_menu_texture()

func _process(delta: float) -> void:
	doodle.position += direction * GameSettings.drift_speed * delta
	doodle.rotation += GameSettings.spin_speed * delta
		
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
	get_tree().change_scene_to_file("res://Scenes/level_6.tscn")
	pass # Replace with function body.


func _on_options_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/options.tscn")
	pass # Replace with function body.


func _on_achievements_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/achievements.tscn")
	pass # Replace with function body.

func _on_skin_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/skins.tscn")
	pass # Replace with function body.

func _on_start_button_mouse_entered() -> void:
	$"MenuContainer/Start Button/LeftSymbol".show()
	$"MenuContainer/Start Button/RightSymbol".show()
	pass # Replace with function body.


func _on_start_button_mouse_exited() -> void:
	$"MenuContainer/Start Button/LeftSymbol".hide()
	$"MenuContainer/Start Button/RightSymbol".hide()
	pass # Replace with function body.


func _on_options_button_mouse_entered() -> void:
	$"MenuContainer/Options Button/LeftSymbol".show()
	$"MenuContainer/Options Button/RightSymbol".show()
	pass # Replace with function body.


func _on_options_button_mouse_exited() -> void:
	$"MenuContainer/Options Button/LeftSymbol".hide()
	$"MenuContainer/Options Button/RightSymbol".hide()
	pass # Replace with function body.


func _on_achievements_button_mouse_entered() -> void:
	$"MenuContainer/Achievements Button/LeftSymbol".show()
	$"MenuContainer/Achievements Button/RightSymbol".show()
	pass # Replace with function body.


func _on_achievements_button_mouse_exited() -> void:
	$"MenuContainer/Achievements Button/LeftSymbol".hide()
	$"MenuContainer/Achievements Button/RightSymbol".hide()
	pass # Replace with function body.
