extends Node3D

class_name Weapon

signal fired()
signal reloaded()

var owner_controller: Node = null
var owner_camera: Camera3D = null

var is_aiming: bool = false

# basic config
@export var fire_rate_rps: float = 10.0 # rounds per second
@export var magazine_size: int = 30
@export var reload_time: float = 1.8
@export var damage: float = 25.0

var ammo_in_mag: int = magazine_size
var can_fire: bool = true
var trigger_down: bool = false

var _fire_cooldown: float = 0.0

func _ready() -> void:
	set_process(true)

func _process(delta: float) -> void:
	if trigger_down:
		try_fire()
	if _fire_cooldown > 0.0:
		_fire_cooldown -= delta

func bind(controller: Node, camera: Camera3D) -> void:
	owner_controller = controller
	owner_camera = camera

func set_aiming(value: bool) -> void:
	is_aiming = value

func trigger_pressed() -> void:
	trigger_down = true
	try_fire()

func trigger_released() -> void:
	trigger_down = false

func try_fire() -> void:
	if not can_fire:
		return
	if _fire_cooldown > 0.0:
		return
	if ammo_in_mag <= 0:
		return
	_fire()

func _fire() -> void:
	ammo_in_mag -= 1
	_fire_cooldown = 1.0 / max(fire_rate_rps, 0.01)
	emit_signal("fired")

	# recoil hook
	if owner_controller and "apply_recoil" in owner_controller:
		owner_controller.apply_recoil(randf_range(-0.6, -0.3), randf_range(-0.25, 0.25))

	_do_fire_impl()

func _do_fire_impl() -> void:
	# to override in subclasses
	pass

func reload() -> void:
	can_fire = false
	await get_tree().create_timer(reload_time).timeout
	ammo_in_mag = magazine_size
	can_fire = true
	emit_signal("reloaded")
