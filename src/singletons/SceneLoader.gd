extends Node

var current_scene: Node

func change_scene_to_file(path: String) -> void:
	var packed := load(path)
	if not packed:
		push_error("Failed to load scene: %s" % path)
		return
	if current_scene and current_scene.get_parent():
		current_scene.get_parent().remove_child(current_scene)
		current_scene.queue_free()
	current_scene = packed.instantiate()
	get_tree().root.add_child(current_scene)
	Game.on_level_loaded(path)
