extends Node2D

var button: Button
# Called when the node enters the scene tree for the first time.
func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	button = $CanvasLayer/Button
