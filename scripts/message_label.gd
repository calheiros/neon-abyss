extends Control

var caption: RichTextLabel
var text: String
# Called when the node enters the scene tree for the first time.
func _ready():
	caption = $RichTextLabel

func start_message(msg):
	var current_text = ""
	var timer: Timer = Timer.new()
	timer.one_shot = true
	add_child(timer)
	
	for c in msg:
		current_text += c
		caption.text = current_text
		timer.start(0.01)
		await (timer.timeout)
