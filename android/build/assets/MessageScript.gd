extends Label

var max_duration: float = 5.0
var duration = max_duration

# Called when the node enters the scene tree for the first time.
@onready var timer: Timer

func _ready():
	timer = $Timer
	timer.connect("timeout", Callable(self, "clear_message"))
	
func show_message(msg):
	text = msg
	timer.start(max_duration)
	
func clear_message():
	text = ""
