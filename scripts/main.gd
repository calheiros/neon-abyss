extends Node3D

func _ready():
	DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_RESIZE_DISABLED, true)
	var item_scene = preload("res://scenes/objects/door.tscn")
	var door = item_scene.instantiate()
	var door_pos = Vector3(2, 0, 1)
	door.global_transform.origin = door_pos
	door.locked = true
	add_child(door)
	#add lighter to scene
	var lighter_scene = preload("res://scenes/objects/lighter.tscn")
	var lighter = lighter_scene.instantiate()
	var lighter_position =  Vector3(-4.73, 1.01, 1.5)
	lighter.global_transform.origin = lighter_position
	lighter.rotation_degrees = Vector3(0, 90, 90)
	add_child(lighter)
	
