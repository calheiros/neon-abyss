extends CanvasLayer

var node
var pause_overlay: Panel
var exit_button: Button

func _ready():
	node = get_tree()
	pause_overlay = $Panel
	exit_button = $Panel/Button
	if exit_button:
		exit_button.pressed.connect(_exit_pressed)

func _exit_pressed():
	get_tree().quit()

func _unhandled_input(_event):
	if (Input.is_action_just_pressed("escape")):
		if node.paused:
			node.paused = false
			Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
			pause_overlay.hide()
		else:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
			node.paused = true
			pause_overlay.show()
