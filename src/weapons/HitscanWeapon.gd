extends Weapon

@export var max_distance: float = 200.0
@export var impact_force: float = 8.0

func _do_fire_impl() -> void:
	if not owner_camera:
		return
	var from := owner_camera.global_position
	var to := from + owner_camera.global_transform.basis.z * -1.0 * max_distance
	var space := get_world_3d().direct_space_state
	var query := PhysicsRayQueryParameters3D.create(from, to)
	query.collide_with_areas = false
	var result := space.intersect_ray(query)
	if result:
		var collider := result.get("collider")
		if collider and collider.has_method("apply_damage"):
			collider.apply_damage(damage)
		var pos: Vector3 = result.get("position")
		var normal: Vector3 = result.get("normal")
		# small impulse if body
		if collider is RigidBody3D:
			(collider as RigidBody3D).apply_impulse(-normal * impact_force)
