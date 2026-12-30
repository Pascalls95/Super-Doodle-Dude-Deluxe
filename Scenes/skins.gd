extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_selected_indicator()
	pass # Replace with function body.

func update_selected_indicator():
	var selected = SkinManager.selected_skin
	
	$Default/LeftSymbol.visible = selected == "default"
	$Default/RightSymbol.visible = selected == "default"

	$"Honoured One"/LeftSymbol.visible = selected == "honoured_one"
	$"Honoured One"/RightSymbol.visible = selected == "honoured_one"
	
	$Santa/LeftSymbol.visible = selected == "santa"
	$Santa/RightSymbol.visible = selected == "santa"
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_default_pressed() -> void:
	SkinManager.select_skin("default")
	update_selected_indicator()
	get_tree().change_scene_to_file("res://Scenes/title_screen.tscn")
	pass # Replace with function body.



func _on_honoured_one_pressed() -> void:
	SkinManager.select_skin("honouredone")
	update_selected_indicator()
	get_tree().change_scene_to_file("res://Scenes/title_screen.tscn")
	pass # Replace with function body.


func _on_santa_pressed() -> void:
	SkinManager.select_skin("santa")
	update_selected_indicator()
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


func _on_default_mouse_entered() -> void:
	$"Default/LeftSymbol".show()
	$"Default/RightSymbol".show()
	pass # Replace with function body.


func _on_default_mouse_exited() -> void:
	$"Default/LeftSymbol".hide()
	$"Default/RightSymbol".hide()
	pass # Replace with function body.


func _on_honoured_one_mouse_entered() -> void:
	$"Honoured One/LeftSymbol".show()
	$"Honoured One/RightSymbol".show()
	pass # Replace with function body.


func _on_honoured_one_mouse_exited() -> void:
	$"Honoured One/LeftSymbol".hide()
	$"Honoured One/RightSymbol".hide()
	pass # Replace with function body.


func _on_santa_mouse_entered() -> void:
	$"Santa/LeftSymbol".hide()
	$"Santa/RightSymbol".hide()
	pass # Replace with function body.


func _on_santa_mouse_exited() -> void:
	$"Santa/LeftSymbol".hide()
	$"Santa/RightSymbol".hide()
	pass # Replace with function body.
