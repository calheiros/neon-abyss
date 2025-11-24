extends RayCast3D

var current_interactable
var player

func _ready():
	player = get_parent().get_parent()
	
func _process(_delta):
	if is_colliding():
		var target = get_collider()
		if is_instance_valid(target) and target.has_method("interact"):
			current_interactable = target
			target.show_interact_msg()
	else:
		current_interactable = null
		UI.clear_action()

func _input(_event):
	if Input.is_action_just_released("interact"):
		if is_instance_valid(current_interactable):
			current_interactable.interact(player)
