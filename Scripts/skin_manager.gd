extends Node

signal skin_changed(skin_id: String)

const SAVE_PATH = "users://skins.cfg"

var skins = {
	"default": preload("res://Assets/Skins/default.tres"),
	"honouredone": preload("res://Assets/Skins/honouredone.tres")
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
