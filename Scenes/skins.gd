extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_default_pressed() -> void:
	SkinManager.select_skin("default")
	get_tree().change_scene_to_file("res://Scenes/title_screen.tscn")
	pass # Replace with function body.



func _on_honoured_one_pressed() -> void:
	SkinManager.select_skin("honouredone")
	get_tree().change_scene_to_file("res://Scenes/title_screen.tscn")
	pass # Replace with function body.


func _on_santa_pressed() -> void:
	SkinManager.select_skin("santa")
	get_tree().change_scene_to_file("res://Scenes/title_screen.tscn")
	pass # Replace with function body.


func _on_back_button_mouse_entered() -> void:
	$"Back Button/LeftSymbol".show()
	$"Back Button/RightSymbol".show()
	pass # Replace with function body.
	

func _on_back_button_mouse_exited() -> void:
	$"Back Button/LeftSymbol".hide()
	$"Back Button/RightSymbol".hide()
	pass # Replace with function body.


func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/title_screen.tscn")
	pass # Replace with function body.
