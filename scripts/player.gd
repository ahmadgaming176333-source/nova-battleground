extends CharacterBody3D

@export var move_speed: float = 7.0
@export var jump_velocity: float = 5.0
@export var mouse_sensitivity: float = 0.003

var gravity: float = 18.0
var camera_pivot: Node3D
var camera: Camera3D

func _ready():
	_setup_inputs()

	camera_pivot = Node3D.new()
	camera_pivot.name = "CameraPivot"
	camera_pivot.position = Vector3(0, 1.5, 0)
	add_child(camera_pivot)

	camera = Camera3D.new()
	camera.position = Vector3(0, 2, 6)
	camera.rotation_degrees.x = -12
	camera.current = true
	camera_pivot.add_child(camera)

func _setup_inputs():
	_add_key("move_forward", KEY_W)
	_add_key("move_back", KEY_S)
	_add_key("move_left", KEY_A)
	_add_key("move_right", KEY_D)
	_add_key("jump", KEY_SPACE)
	_add_key("fire", KEY_F)

func _add_key(action: String, key: Key):
	if not InputMap.has_action(action):
		InputMap.add_action(action)

	var event = InputEventKey.new()
	event.physical_keycode = key
	InputMap.action_add_event(action, event)

func _physics_process(delta):
	if not is_on_floor():
		velocity.y -= gravity * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	var input_dir = Input.get_vector(
		"move_left",
		"move_right",
		"move_forward",
		"move_back"
	)

	var direction = transform.basis * Vector3(
		input_dir.x, 0, input_dir.y
	)

	direction.y = 0
	direction = direction.normalized()

	velocity.x = direction.x * move_speed
	velocity.z = direction.z * move_speed

	move_and_slide()

	if Input.is_action_just_pressed("fire"):
		print("Fire button pressed!")

