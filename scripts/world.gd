
extends Node3D

const PLAYER_SCRIPT = preload("res://scripts/player.gd")
const HUD_SCRIPT = preload("res://scripts/hud.gd")

func _ready():
	_make_environment()
	_make_island()
	_make_cover()
	_make_player()
	_make_hud()

func _make_environment():
	var env = WorldEnvironment.new()
	var e = Environment.new()
	e.background_mode = Environment.BG_SKY
	e.sky = Sky.new()
	e.sky.sky_material = ProceduralSkyMaterial.new()
	e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	e.ambient_light_color = Color(0.65, 0.72, 0.8)
	e.ambient_light_energy = 0.8
	env.environment = e
	add_child(env)

	var sun = DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48, -25, 0)
	sun.light_energy = 1.25
	add_child(sun)

func _make_island():
	var ground = MeshInstance3D.new()
	var mesh = PlaneMesh.new()
	mesh.size = Vector2(220, 220)
	ground.mesh = mesh
	ground.position.y = -0.2

	var mat = StandardMaterial3D.new()
	mat.albedo_color = Color(0.20, 0.34, 0.19)
	mat.roughness = 1.0
	ground.material_override = mat
	add_child(ground)

	# Ground collision
	var floor_body = StaticBody3D.new()
	floor_body.name = "IslandFloor"
	floor_body.position.y = -0.7

	var floor_collision = CollisionShape3D.new()
	var floor_shape = BoxShape3D.new()
	floor_shape.size = Vector3(220, 1, 220)
	floor_collision.shape = floor_shape

	floor_body.add_child(floor_collision)
	add_child(floor_body)

	# Raised central terrain and shoreline rocks
	for i in range(14):
		var rock = MeshInstance3D.new()
		var sphere = SphereMesh.new()
		sphere.radius = randf_range(2.0, 6.0)
		sphere.height = sphere.radius * 1.2
		rock.mesh = sphere
		rock.position = Vector3(
			randf_range(-100, 100),
			-1.0,
			randf_range(-100, 100)
		)
		rock.scale.y = 0.45

		var rm = StandardMaterial3D.new()
		rm.albedo_color = Color(0.25, 0.29, 0.27)
		rock.material_override = rm
		add_child(rock)

func _make_cover():
	for i in range(45):
		var x = randf_range(-90, 90)
		var z = randf_range(-90, 90)
		if Vector2(x, z).length() < 14:
			continue
		_tree(Vector3(x, 0, z))

	_building(Vector3(18, 0, -16), Vector3(12, 6, 10))
	_building(Vector3(-28, 0, 22), Vector3(10, 5, 8))
	_building(Vector3(42, 0, 35), Vector3(14, 7, 12))
	_building(Vector3(-48, 0, -35), Vector3(9, 5, 9))

func _tree(pos: Vector3):
	var trunk = MeshInstance3D.new()
	var cm = CylinderMesh.new()
	cm.top_radius = 0.35
	cm.bottom_radius = 0.55
	cm.height = 3.2
	trunk.mesh = cm
	trunk.position = pos + Vector3(0, 1.6, 0)

	var brown = StandardMaterial3D.new()
	brown.albedo_color = Color(0.25, 0.14, 0.08)
	trunk.material_override = brown
	add_child(trunk)

	var crown = MeshInstance3D.new()
	var sm = SphereMesh.new()
	sm.radius = randf_range(1.8, 2.8)
	crown.mesh = sm
	crown.position = pos + Vector3(0, 4.0, 0)

	var green = StandardMaterial3D.new()
	green.albedo_color = Color(0.10, randf_range(0.22, 0.38), 0.11)
	crown.material_override = green
	add_child(crown)

func _building(pos: Vector3, size: Vector3):
	var b = MeshInstance3D.new()
	var box = BoxMesh.new()
	box.size = size
	b.mesh = box
	b.position = pos + Vector3(0, size.y / 2, 0)

	var m = StandardMaterial3D.new()
	m.albedo_color = Color(0.42, 0.39, 0.32)
	b.material_override = m
	add_child(b)

func _make_player():
	var p = CharacterBody3D.new()
	p.name = "Player"
	p.set_script(PLAYER_SCRIPT)
	p.position = Vector3(0, 2, 0)
	add_child(p)

func _make_hud():
	var hud = CanvasLayer.new()
	hud.set_script(HUD_SCRIPT)
	add_child(hud)
