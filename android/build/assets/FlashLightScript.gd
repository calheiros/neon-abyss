extends SpotLight3D

var max_time_warm: float = 15.0
var min_time_warm: float = 5.0
var time_warm = max_time_warm
var can_light: bool = true

@onready var audio: AudioStreamPlayer
# Called when the node enters the scene tree for the first time.
func _ready():
	visible = false
	audio = $AudioStreamPlayer

func _process(delta):
	if visible:
		time_warm -= delta
		if time_warm <= 0:
			time_warm = 0
			can_light = false
			Global.show_message(_get_random_overheat_message())
			_turn_off()
	else: 
		time_warm += delta
		if time_warm >= max_time_warm:
			time_warm = max_time_warm
			can_light = true
		
func _input(_event):
	if Input.is_action_just_pressed("toggle_light"):
		if visible:
			_turn_off()
		else:
			if not can_light:
				Global.show_message(_get_random_try_light_message())
				return
			_turn_on()

func _turn_off():
	visible = false
	audio.stream = load("res://sounds/isqueiro_OFF.wav")
	audio.play()
	

func _turn_on():
	visible = true
	audio.stream = load("res://sounds/isqueiro_ON.wav")
	audio.play()
	

func _get_random_overheat_message() -> String:
	var messages = [
		"O isqueiro falhou por causa do calor. Maldito!",
		"O isqueiro apagou! Esse troço não aguenta nada.",
		"Droga, o isqueiro fritou! Preciso esperar esfriar.",
		"Esse isqueiro é uma piada. Apagou por causa do calor.",
		"Superaqueceu e apagou. Preciso dar um tempo para essa porcaria."
	]
	return messages[randi() % messages.size()]

func _get_random_try_light_message() -> String:
	var messages = [
		"Esse desgraça não acende de jeito nenhum enquanto está quente.",
		"Não adianta, o isqueiro está fervendo. Preciso esperar.",
		"Ai, não vai mesmo, está quente demais!",
		"Esse troço não vai funcionar enquanto estiver quente.",
		"O isqueiro está pegando fogo... mas não do jeito certo."
	]
	return messages[randi() % messages.size()]
