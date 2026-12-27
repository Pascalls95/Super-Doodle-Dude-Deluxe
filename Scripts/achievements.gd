extends Control

@onready var achievement_list = $ScrollContainer/VBoxContainer
@onready var title_label = $Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	title_label.text = "ACHIEVEMENTS"
	display_achievements()
	pass # Replace with function body.
	
func display_achievements():
	for child in achievement_list.get_children():
		child.queue_free()

	for id in AchievementManager.achievements:
		var achievement = AchievementManager.achievements[id]
	
		var panel = PanelContainer.new()
		var container = VBoxContainer.new()
	
		var name_label = Label.new()
		name_label.text = achievement["name"]
		name_label.add_theme_font_size_override("font_size", 24)
		
		var description_label = Label.new()
		description_label.text = achievement["description"]
	
		var status_label = Label.new()
	
		if AchievementManager.is_unlocked(id):
			status_label.text = "UNLOCKED"
		else:
			status_label.text = "LOCKED"
		
		container.add_child(name_label)
		container.add_child(description_label)
		container.add_child(status_label)
		
		panel.add_child(container)
		achievement_list.add_child(panel)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/title_screen.tscn")
	pass # Replace with function body.
