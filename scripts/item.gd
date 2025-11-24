extends StaticBody3D
class_name Item

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func _on_interact(player: Player):
	pass

func interact(player: Player):
	_on_interact(player)
