extends Node

signal skin_changed(skin_id: String)

const SAVE_PATH = "users://skins.cfg"

var skins = {
	"default": {
		"frames": preload("res://Assets/Skins/default.tres"),
		"menu_texture": preload("res://Assets/Player/default/Super Doodle Dude (1).png"),
		"offset": Vector2(0, 0)
		},
		
	"honouredone": {
		"frames": preload("res://Assets/Skins/honouredone.tres"),
		"menu_texture": preload("res://Assets/Player/honouredone/Super Doodle Dude (24).png"),
		"offset": Vector2(0, -15)
		},
	
	"santa": {
		"frames": preload("res://Assets/Skins/santa.tres"),
		"menu_texture": preload("res://Assets/Player/santa/Super Doodle Dude (35).png"),
		"offset": Vector2(0, -15)
	}
}

var selected_skin: String = "default"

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
	return skins[selected_skin]["frames"]
	
func get_menu_texture() -> Texture2D:
	return skins[selected_skin]["menu_texture"]
	
func get_skin_offset() -> Vector2:
	return skins[selected_skin]["offset"]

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
