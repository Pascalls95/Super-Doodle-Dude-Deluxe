extends Node

const SAVE_PATH = "users://achievements.cfg"

var achievements = {
	# you guys got this reference right? ↑ 
	"oooh_shiny": {
		"name": "Oooh, Shiny!",
		"description": "Collect your first coin."
	}
}

var unlocked_achievements: Array[String] = []
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	load_achievements()
	pass # Replace with function body.

func unlock_achievement(id: String):
	if not achievements.has(id):
		return
	if unlocked_achievements.has(id):
		return
	unlocked_achievements.append(id)
	save_achievements()
	print("Achievement Unlocked: ", achievements[id]["name"])
	
func is_unlocked(id: String) -> bool:
	return unlocked_achievements.has(id)

func save_achievements():
	var config = ConfigFile.new()
	config.set_value("achievements", "unlocked", unlocked_achievements)
	config.save(SAVE_PATH) 
	
func load_achievements():
	var config = ConfigFile.new()
	
	if config.load(SAVE_PATH) != OK:
		return
		
	var saved_achievements = config.get_value("achievements", "unlocked", [])

	for id in saved_achievements:
		if achievements.has(id) and not unlocked_achievements.has(id):
			unlocked_achievements.append(id)
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
