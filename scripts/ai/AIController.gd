extends Node
class_name AIController

@export var target_path: NodePath
var _target: Node3D

func _ready() -> void:
	if target_path != NodePath(""):
		_target = get_node_or_null(target_path)

func get_target_global_position() -> Vector3:
	return _target.global_transform.origin if _target else Vector3.ZERO
