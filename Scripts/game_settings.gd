extends Node

var drift_speed := 100.0
var spin_speed := 0.75

const SAVE_PATH ="users://settings.cfg"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	load_settings()
	pass # Replace with function body.

func save_settings() -> void:
	var config = ConfigFile.new()
	
	config.set_value("title_screen", "drift_speed", drift_speed)
	config.set_value("title_screen", "spin_speed", spin_speed)
	config.save(SAVE_PATH)
	
func load_settings() -> void:
	var config = ConfigFile.new()
	
	if config.load(SAVE_PATH) == OK:
		drift_speed = config.get_value("title_screen", "drift_speed", 100.0)
		spin_speed = config.get_value("title_screen", "spin_speed", 0.75)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
