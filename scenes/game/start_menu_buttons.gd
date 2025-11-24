extends Button

@export var button_id: String
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

func _pressed():
	if (button_id == "start"):
		get_tree().change_scene_to_file("res://scenes/game/main.tscn")
