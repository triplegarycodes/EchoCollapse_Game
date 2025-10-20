extends CharacterBody3D
class_name Player

@export var move_speed: float = 6.0
@export var sprint_multiplier: float = 1.6
@export var jump_velocity: float = 4.5

var _camera: Node3D
var _yaw: float = 0.0
var _pitch: float = 0.0
var _gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

func _ready() -> void:
	_camera = get_node_or_null("CameraRig")
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		_yaw -= event.relative.x * GameConfig.mouse_sensitivity
		_pitch -= event.relative.y * GameConfig.mouse_sensitivity * (GameConfig.invert_y ? -1.0 : 1.0)
		_pitch = clamp(_pitch, -89.0, 89.0)

func _physics_process(delta: float) -> void:
	var input_dir := InputManager.move_vector()
	var speed := move_speed * (InputManager.is_sprinting() ? sprint_multiplier : 1.0)
	var forward := -global_transform.basis.z
	var right := global_transform.basis.x
	var direction := (forward * input_dir.y + right * input_dir.x).normalized()
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	if not is_on_floor():
		velocity.y -= _gravity * delta
	elif Input.is_action_just_pressed(InputManager.ACTION_JUMP):
		velocity.y = jump_velocity
	move_and_slide()
	_update_rotation()

func _update_rotation() -> void:
	rotation_degrees.y = _yaw
	if _camera:
		_camera.rotation_degrees.x = _pitch
