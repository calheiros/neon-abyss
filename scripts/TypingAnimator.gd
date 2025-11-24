extends Node
signal typing_finished

var typing_time: float
var target_label: Label
var message: String
var typing_stop = false

func _init(label: Label, msg: String, typing_interval: float) -> void:
	target_label = label
	message = msg
	typing_time = typing_interval

func start_typing() -> void:
	var current_text = ""
	var timer: Timer = Timer.new()
	timer.one_shot = true
	add_child(timer)

	for i in range(message.length()):
		if typing_stop:
			_on_loop_stop(timer)
			return
		
		current_text += message[i]
		target_label.text = current_text
		timer.start(typing_time)
		await(timer.timeout)
		
	_on_loop_stop(timer)
	
func _on_loop_stop(timer):
	remove_child(timer)
	timer.queue_free()
	emit_signal("typing_finished")
	
func stop_typing() -> void:
	typing_stop = true
