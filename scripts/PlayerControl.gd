extends CharacterBody3D
class_name Player

const SPEED = 4.0
const RUN_SPEED = 8.0
const JUMP_VELOCITY = 4.0

var sensitivity: float = 0.5
var min_pitch: float = -70.0
var max_pitch: float = 80.0
var yaw: float = 0.0
var pitch: float = 0.0
#Oscillation parameters for camera bobbing effect
var walk_bob_frequency: float = 8.0  # Frequency of the bobbing (how fast it oscillates)
var walk_bob_amplitude: float = 0.03 # Amplitude of the bobbing (how much it oscillates)
var bobbing_time: float = 0.0  # Timer to track bobbing
var run_bob_frequency: float = 12.0
var run_bob_amplitude: float = 0.05 
# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
var camera: Camera3D
var initial_camera_position: Vector3

var player_hand: MeshInstance3D
var initial_arm_position: Vector3
# Variáveis para o controle de deslize
var swipe_threshold = 15
var touch_start = Vector2()
var is_swiping = false
var viewport_size
var _can_move = true

func _ready():
	Global.set_player(self)
	camera = $Camera3D
	player_hand =$Arm
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	initial_camera_position = camera.transform.origin
	viewport_size = get_viewport().get_visible_rect().size
	
func _input(event):
	if not _can_move:
		return

	var is_touch_event = event is InputEventScreenTouch
	if is_touch_event:
		if event.pressed and event.position.x < viewport_size.x / 2:
			touch_start = event.position
			is_swiping = true
		elif not event.pressed:
			is_swiping = false
	#capture mouse
	if (event is InputEventScreenTouch and event.position.x < viewport_size.x / 2):
		print("position: " + str(event.position.x) + ", size_x: " + str(viewport_size.x))
		return
		
	if (event is InputEventMouseMotion and Input.get_mouse_mode() ==
		Input.MOUSE_MODE_CAPTURED) or is_touch_event:
		
		yaw -= event.relative.x * sensitivity
		pitch -= event.relative.y * ((sensitivity / 2) if is_touch_event else sensitivity)
		pitch = clamp(pitch, min_pitch, max_pitch)
		
		rotation_degrees.y = yaw
		camera.rotation_degrees.x = pitch

func _physics_process(delta):
	_apply_gravity(delta)
	
	if not _can_move:
		return
	
	_handle_jump()
	_handle_movement(delta)

func _handle_movement(delta):
	var current_bob_frequency = walk_bob_frequency
	var current_bob_amplitude = walk_bob_amplitude
	var current_speed = SPEED
	if (Input.is_action_pressed("ui_run")):
		current_speed = RUN_SPEED
		current_bob_frequency = run_bob_frequency
		current_bob_amplitude = run_bob_amplitude
	
	var direction = Vector3()
	if is_swiping:
		var swipe_direction = detect_swipe_direction()
		if swipe_direction == "left":
			direction.x = -1
		elif swipe_direction == "right":
			direction.x = 1
		elif swipe_direction == "up":
			direction.z = -1
		elif swipe_direction == "down":
			direction.z = 1
		Global.show_message(str(direction))
	else:
		var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
		direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if direction:
		velocity.x = direction.x * current_speed
		velocity.z = direction.z * current_speed
		# Update bobbing time based on movement
		bobbing_time += delta * current_bob_frequency
		# Apply the bobbing effect to the camera if moving
		if camera:
			var bob_offset = Vector3(0, sin(bobbing_time) * current_bob_amplitude, 0)
			camera.transform.origin = initial_camera_position + bob_offset
	else:
		velocity.x = move_toward(velocity.x, 0, current_speed)
		velocity.z = move_toward(velocity.z, 0, current_speed)
		bobbing_time = 0.0
		if camera:
			camera.transform.origin = initial_camera_position
	
	move_and_slide()

func _handle_jump():
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

func _apply_gravity(delta):
	if not is_on_floor():
		velocity.y -= gravity * delta
		

func detect_swipe_direction():
	var touch_end = get_viewport().get_mouse_position()
	var swipe = touch_end - touch_start
	if swipe.length() > swipe_threshold:
		if abs(swipe.x) > abs(swipe.z):
			return "left" if swipe.x < 0 else "right"
		else:
			return "up" if swipe.y < 0 else "down"
	return ""

func equipe_item(item) -> bool:
	print("call to equipe")
	if not is_instance_valid(item):
		return false
	print("Call equipe on player " + item.name)
	if item.get_parent():
		item.get_parent().remove_child(item)
	
	player_hand.add_child(item)
	item.transform = Transform3D.IDENTITY
	return true

func block_movement() -> void:
	_can_move = false
	
func release_movement() -> void: 
	_can_move = true
