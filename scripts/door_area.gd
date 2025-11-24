extends Area3D

var is_open: bool
var locked: bool
var audio_player: AudioStreamPlayer3D
var audio_open
var audio_close
@export var animation: AnimationPlayer
@export var door_id: String

func _ready():
	animation = $Hinge/CSGBox3D/AnimationPlayer
	audio_player = $AudioStreamPlayer3D
	audio_close = load("res://sounds/door_hinge_close.wav")
	audio_open = load("res://sounds/door_hinge_open.wav")
	
func interact(player: Player):
	if locked:
		UI.write_info("This door is locked")
		return

	if not animation.is_playing():
		if is_open:
			animation.play("close")
			audio_player.stream = audio_close
		else:
			animation.play("open")
			audio_player.stream = audio_open
		audio_player.play()
		is_open = !is_open

func can_interact():
	return false

func show_interact_msg():
	var action = "close" if is_open else "open"
	UI.write_action("Press E to " + action, "")

func clear_interact_msg():
	UI.clear_action()
