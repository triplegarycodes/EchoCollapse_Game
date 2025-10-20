extends Node3D
class_name Weapon

signal fired(origin, direction)

@export var fire_rate_rps: float = 10.0
@export var is_hitscan: bool = true
@export var damage: float = 20.0

var _cooldown: float = 0.0

func _process(delta: float) -> void:
	if _cooldown > 0.0:
		_cooldown -= delta
	if InputManager.is_firing() and _cooldown <= 0.0:
		_fire()

func _fire() -> void:
	_cooldown = 1.0 / max(0.001, fire_rate_rps)
	var origin := global_transform.origin
	var dir := -global_transform.basis.z
	emit_signal("fired", origin, dir)
	EventBus.emit_safe("weapon_fired", [self, origin, dir])
