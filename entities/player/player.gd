class_name Player
extends CharacterBody3D

const SPEED = 5.0
const JUMP_VELOCITY = 4.5
const SENS_SCALAR = 1000
const MAX_HP: int = 100

@export var hp: int

const PLAYER_COLOR_ORANGE = preload("uid://csohdl11y5v2l")
const PLAYER_COLOR_BLUE = preload("uid://ds1i2m56md1t5")

const BULLET = preload("uid://dgeds8jfa4ott")

@onready var body: MeshInstance3D = $Body
@onready var head: Node3D = $Head
@onready var camera: Camera3D = $Head/Camera3D
@onready var fire_point: Node3D = $Head/Gun/FirePoint

func _enter_tree() -> void:
	print(int(str(name)), "   ", multiplayer.get_unique_id())
	set_multiplayer_authority(int(str(name)))

func _ready() -> void:
	if not is_multiplayer_authority():
		body.set_surface_override_material(0, PLAYER_COLOR_ORANGE)
		head.set_surface_override_material(0, PLAYER_COLOR_ORANGE)
		return
	
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	body.visible = false
	camera.current = true
	hp = MAX_HP

func _input(event) -> void:
	if not is_multiplayer_authority():
		return
	
	if event.is_action_pressed("fire"):
		var bullet_data = {
			"position": fire_point.global_position, 
			"direction": -head.global_transform.basis.z
		}
		if multiplayer.is_server():
			MultiplayerObjects.spawn_bullet(bullet_data)
		else:
			MultiplayerObjects.spawn_bullet.rpc_id(1, bullet_data)
		#MultiplayerSpawners.spawn_bullet.rpc(fire_point.global_position, -head.global_transform.basis.z)
		#SignalB.fire_weapon.emit(fire_point.global_position, -head.transform.basis.z)
	
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * UserPrefs.mouse_sens / SENS_SCALAR)
		head.rotate_x(-event.relative.y * UserPrefs.mouse_sens / SENS_SCALAR)
		head.rotation.x = clamp(head.rotation.x, deg_to_rad(-80.0), deg_to_rad(80.0))

func _physics_process(delta: float) -> void:
	if not is_multiplayer_authority():
		return
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("left", "right", "forward", "back")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
