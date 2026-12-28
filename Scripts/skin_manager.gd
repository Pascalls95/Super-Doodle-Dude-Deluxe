extends Node

signal skin_changed(skin_id: String)

const SAVE_PATH = "users://skins.cfg"

var skins = {
	"default": preload("res://Assets/Skins/default.tres"),
	"honouredone": preload("res://Assets/Skins/honouredone.tres")
}

var selected_skin: String = "honouredone"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	load_skin()
	pass # Replace with function body.
	
func select_skin(skin_id: String):
	if not skins.has(skin_id):
		return
	
	selected_skin = skin_id
	
	save_skin()
	
	skin_changed.emit(selected_skin) 

func get_sprite_frames() -> SpriteFrames:
	return skins[selected_skin]
	
func get_menu_texture() -> Texture2D:
	return skins[selected_skin].get_frame_texture("idle", 0)

func save_skin():
	var config = ConfigFile.new()
	
	config.set_value("skin", "selected", selected_skin)
	config.save(SAVE_PATH)

func load_skin():
	var config = ConfigFile.new()
	
	if config.load(SAVE_PATH) == OK:
		var saved_skin = config.get_value("skin", "selected", "default")
		
		if skins.has(saved_skin):
			selected_skin = saved_skin

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
