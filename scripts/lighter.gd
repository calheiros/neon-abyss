extends StaticBody3D

var max_time_warm: float = 15.0
var min_time_warm: float = 5.0
var time_warm = max_time_warm
var can_light: bool = true
var equiped: bool = false
var fire: OmniLight3D
var col_area: CollisionShape3D
var off_sound
var on_sound
@onready var audio: AudioStreamPlayer

func _ready():
	audio = $AudioStreamPlayer
	fire = $OmniLight3D
	col_area = $CollisionShape3D
	off_sound = load("res://sounds/isqueiro_OFF.wav")
	on_sound = load("res://sounds/isqueiro_ON.wav")
	fire.visible = false

func _process(delta):
	if fire.visible:
		time_warm -= delta
		if time_warm <= 0:
			time_warm = 0
			can_light = false
			UI.write_info(_get_random_overheat_message())
			_turn_off()
	else: 
		time_warm += delta
		if time_warm >= max_time_warm:
			time_warm = max_time_warm
			can_light = true
		
func _input(_event):
	if not equiped:
		return
		
	if Input.is_action_just_pressed("toggle_light"):
		if fire.visible:
			_turn_off()
		else:
			if not can_light:
				UI.write_info(_get_random_try_light_message())
				return
			_turn_on()

func _turn_off():
	fire.visible = false
	audio.stream = off_sound
	audio.play()
	

func _turn_on():
	fire.visible = true
	audio.stream = on_sound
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


func interact(player: Player):
	if (player and player.equipe_item(self)):
		equiped = true
		if is_instance_valid(col_area):
			col_area.free()
		UI.write_action("APERTE (F) PARA USAR O ISQUEIRO", "")

func show_interact_msg():
	UI.write_action("(E) PARA EQUIPAR", "")
