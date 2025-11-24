extends PanelContainer

var max_duration: float = 3.5
var duration = max_duration
var typing_time: float = 0.02
var min_duration: float = 2.0
const TypingAnimator = preload("res://scripts/TypingAnimator.gd")
var typing_animator: TypingAnimator = null
var info_label: Label
var dialog_messages = ["Olá", "Meu nome é kaike", "Como posso ajudar?"]
var message_index = 0

@onready var timer: Timer

func _ready():
	visible = false
	info_label = $InfoLabel
	timer = $Timer
	timer.connect("timeout", Callable(self, "clear_message"))

func _input(event):
	if event.is_action_pressed("interact"):
		if not dialog_messages.is_empty():
			if message_index == dialog_messages.size():
				dialog_messages = []
				message_index = 0
				Global.get_player().release_movement()
			else:
				write_message(dialog_messages[message_index], true)
				message_index += 1
				
func write_message(msg, await_confirm: bool = false):
	visible = true
	var clear_delay = duration - (msg.length() * typing_time)
	if clear_delay < min_duration:
		clear_delay = min_duration
	_start_typing(msg)
	timer.start(clear_delay)
	if (await_confirm):
		Global.get_player().block_movement()
	
func clear_message():
	info_label.text = ""
	visible = false
	Global.get_player().release_movement()

func _start_typing(msg):
	if typing_animator != null:
		typing_animator.stop_typing()
		remove_child(typing_animator)
		typing_animator.queue_free()
		
	typing_animator = TypingAnimator.new(info_label, msg, 0.02)
	add_child(typing_animator)
	typing_animator.start_typing()
