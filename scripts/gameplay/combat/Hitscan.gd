extends Node
class_name Hitscan

@export var max_distance: float = 200.0
@export var damage: float = 20.0

func fire(origin: Vector3, direction: Vector3) -> void:
	var space := get_world_3d().direct_space_state
	var query := PhysicsRayQueryParameters3D.new()
	query.from = origin
	query.to = origin + direction.normalized() * max_distance
	query.collision_mask = 0xFFFFFFFF
	var result := space.intersect_ray(query)
	if result and result.has("collider"):
		EventBus.emit_safe("damage_applied", [result["collider"], damage, result])
