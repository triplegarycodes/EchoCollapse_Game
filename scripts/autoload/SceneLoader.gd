extends Node
class_name SceneLoader

var _current_path: String = ""

func change_scene_to(path: String) -> void:
	if _current_path == path:
		return
	_current_path = path
	var error := get_tree().change_scene_to_file(path)
	if error == OK:
		EventBus.emit_safe("scene_changed", [path])
