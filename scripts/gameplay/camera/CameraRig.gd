extends Node3D
class_name CameraRig

@export var base_fov := 95.0
@onready var camera: Camera3D = $Camera3D

func _ready() -> void:
	camera.fov = GameConfig.fov_degrees

func apply_aim(is_aiming: bool) -> void:
	var target_fov := is_aiming ? base_fov * 0.8 : base_fov
	camera.fov = lerp(camera.fov, target_fov, 0.2)
