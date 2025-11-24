extends CSGBox3D

var open = false
var can_interact = true

@export var animation: AnimationPlayer

func _ready():
	animation = $AnimationPlayer
	
func interact():
	if not animation.is_playing():
		if open:
			animation.play("close")
		else:
			animation.play("open")
		open = !open

func show_interact_msg():
	Global.interact_label.text = "Press E to open/close"

func hide_interact_msg():
	Global.interact_label.text = ""
