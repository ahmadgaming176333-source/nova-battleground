extends CharacterBody3D

@export var speed := 7.0
@export var jump_velocity := 5.5
var gravity := 18.0
var yaw := 0.0
var pitch := -0.18
var camera_pivot: Node3D
var fire_cooldown := 0.0

func _ready():
    var body = MeshInstance3D.new()
    var capsule = CapsuleMesh.new()
    capsule.radius = 0.48
    capsule.height = 1.9
    body.mesh = capsule
    body.position.y = 1.0
    var armor = StandardMaterial3D.new()
    armor.albedo_color = Color(0.12,0.20,0.25)
    body.material_override = armor
    add_child(body)
    var head = MeshInstance3D.new()
    var sm = SphereMesh.new()
    sm.radius = 0.32
    head.mesh = sm
    head.position.y = 2.05
    var hm = StandardMaterial3D.new()
    hm.albedo_color = Color(0.72,0.55,0.39)
    head.material_override = hm
    add_child(head)
    var col = CollisionShape3D.new()
    var shape = CapsuleShape3D.new()
    shape.radius = 0.48
    shape.height = 1.9
    col.shape = shape
    col.position.y = 1.0
    add_child(col)
    camera_pivot = Node3D.new()
    camera_pivot.position = Vector3(0,2.0,0)
    add_child(camera_pivot)
    var camera = Camera3D.new()
    camera.position = Vector3(0,2.3,6.5)
    camera.rotation_degrees.x = -12
    camera.current = true
    camera_pivot.add_child(camera)

func _physics_process(delta):
    fire_cooldown = maxf(0.0, fire_cooldown-delta)
    if not is_on_floor():
        velocity.y -= gravity * delta
    if Input.is_action_just_pressed("jump") and is_on_floor():
        velocity.y = jump_velocity
    var input_dir = Vector2(
        float(Input.is_action_pressed("move_right")) - float(Input.is_action_pressed("move_left")),
        float(Input.is_action_pressed("move_back")) - float(Input.is_action_pressed("move_forward"))
    )
    var direction = (global_transform.basis * Vector3(input_dir.x,0,input_dir.y)).normalized()
    if direction.length() > 0:
        velocity.x = direction.x * speed
        velocity.z = direction.z * speed
        yaw = lerp_angle(yaw, atan2(-direction.x,-direction.z), delta*8.0)
        rotation.y = yaw
    else:
        velocity.x = move_toward(velocity.x,0,speed*delta*4)
        velocity.z = move_toward(velocity.z,0,speed*delta*4)
    move_and_slide()
    if Input.is_action_pressed("fire") and fire_cooldown <= 0:
        fire_cooldown = 0.22
        print("NOVA: firing prototype shot")
