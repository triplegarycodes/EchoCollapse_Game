extends CharacterBody3D

@onready var camera_pivot: Node3D = $CameraPivot
@onready var camera: Camera3D = $CameraPivot/Camera3D
@onready var collision_shape: CollisionShape3D = $CollisionShape3D
@onready var weapon_socket: Node3D = $CameraPivot/WeaponSocket

const GRAVITY: float = 32.0
const BASE_SPEED: float = 6.0
const SPRINT_SPEED: float = 9.5
const CROUCH_SPEED: float = 3.0
const ACCEL: float = 12.0
const AIR_ACCEL: float = 2.5
const JUMP_VELOCITY: float = 6.0

const MAX_PITCH_DEG: float = 85.0

var yaw_deg: float = 0.0
var pitch_deg: float = 0.0

var is_crouching: bool = false
var default_capsule_height: float = 1.4
var crouch_capsule_height: float = 0.9
var default_camera_height: float = 0.8
var crouch_camera_height: float = 0.55

var want_fire: bool = false
var want_aim: bool = false

var current_weapon: Node = null

func _ready() -> void:
	# Cache default collider/camera heights
	var capsule := collision_shape.shape as CapsuleShape3D
	if capsule:
		default_capsule_height = capsule.height
		crouch_capsule_height = max(0.5, default_capsule_height * 0.64)
    default_camera_height = camera_pivot.position.y
	crouch_camera_height = default_camera_height * 0.72
	
	# Equip starter weapon
	_equip_default_weapon()

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and not Game.is_paused:
		var sens := Settings.mouse_sensitivity
		var invert := Settings.invert_y
		yaw_deg -= event.relative.x * sens
		pitch_deg -= event.relative.y * sens * (invert ? -1.0 : 1.0)
		pitch_deg = clamp(pitch_deg, -MAX_PITCH_DEG, MAX_PITCH_DEG)
		_update_look()

func _update_look() -> void:
	rotation_degrees.y = yaw_deg
	camera_pivot.rotation_degrees.x = pitch_deg

func _physics_process(delta: float) -> void:
	if Game.is_paused:
		return
	_handle_pause_toggle()
	_handle_crouch()
	_handle_movement(delta)
	_handle_jump()
	_handle_weapon_input()
	
	move_and_slide()

func _handle_pause_toggle() -> void:
	if InputManager.is_just_pressed("pause"):
		Game.set_paused(not Game.is_paused)
		Input.set_mouse_mode(Game.is_paused ? Input.MOUSE_MODE_VISIBLE : Input.MOUSE_MODE_CAPTURED)

func _handle_movement(delta: float) -> void:
	var input_dir := Vector2.ZERO
	input_dir.y -= int(InputManager.is_pressed("move_forward"))
	input_dir.y += int(InputManager.is_pressed("move_backward"))
	input_dir.x -= int(InputManager.is_pressed("move_left"))
	input_dir.x += int(InputManager.is_pressed("move_right"))
	input_dir = input_dir.normalized()
	
	var basis := global_transform.basis
	var forward := -basis.z
	var right := basis.x
	forward.y = 0.0
	right.y = 0.0
	forward = forward.normalized()
	right = right.normalized()
	
	var desired_vel := (forward * input_dir.y + right * input_dir.x)
	var target_speed := BASE_SPEED
	if is_crouching:
		target_speed = CROUCH_SPEED
	elif InputManager.is_pressed("sprint") and input_dir.length() > 0.0:
		target_speed = SPRINT_SPEED
	desired_vel *= target_speed
	
	var accel := is_on_floor() ? ACCEL : AIR_ACCEL
	velocity.x = move_toward(velocity.x, desired_vel.x, accel * delta)
	velocity.z = move_toward(velocity.z, desired_vel.z, accel * delta)
	
	# gravity
	if not is_on_floor():
		velocity.y -= GRAVITY * delta
	else:
		# stick to ground
		velocity.y = -0.1

func _handle_jump() -> void:
	if InputManager.is_just_pressed("jump") and is_on_floor() and not is_crouching:
		velocity.y = JUMP_VELOCITY

func _handle_crouch() -> void:
	is_crouching = InputManager.is_pressed("crouch")
	var capsule := collision_shape.shape as CapsuleShape3D
	if capsule:
		capsule.height = lerp(capsule.height, is_crouching ? crouch_capsule_height : default_capsule_height, 0.15)
	var target_y := is_crouching ? crouch_camera_height : default_camera_height
    camera_pivot.position.y = lerp(camera_pivot.position.y, target_y, 0.15)

func _handle_weapon_input() -> void:
	want_fire = InputManager.is_pressed("fire")
	want_aim = InputManager.is_pressed("aim")
	if current_weapon and "set_aiming" in current_weapon:
		current_weapon.set_aiming(want_aim)
	if current_weapon and "trigger_pressed" in current_weapon and "trigger_released" in current_weapon:
		if want_fire:
			current_weapon.trigger_pressed()
		else:
			current_weapon.trigger_released()
	if current_weapon and InputManager.is_just_pressed("reload") and "reload" in current_weapon:
		current_weapon.reload()

func apply_recoil(delta_pitch: float, delta_yaw: float) -> void:
	pitch_deg = clamp(pitch_deg + delta_pitch, -MAX_PITCH_DEG, MAX_PITCH_DEG)
	yaw_deg += delta_yaw
	_update_look()

func _equip_default_weapon() -> void:
	var weapon_scene := load("res://scenes/weapons/HitscanRifle.tscn")
	if weapon_scene:
		current_weapon = weapon_scene.instantiate()
		weapon_socket.add_child(current_weapon)
		if "bind" in current_weapon:
			current_weapon.bind(self, camera)
