extends Node
class_name GameConfig

var mouse_sensitivity: float = 0.1
var fov_degrees: float = 95.0
var invert_y: bool = false
var master_volume_db: float = 0.0
var sfx_volume_db: float = -2.0
var music_volume_db: float = -6.0

func _to_dict() -> Dictionary:
	return {
		"mouse_sensitivity": mouse_sensitivity,
		"fov_degrees": fov_degrees,
		"invert_y": invert_y,
		"master_volume_db": master_volume_db,
		"sfx_volume_db": sfx_volume_db,
		"music_volume_db": music_volume_db,
	}

func _from_dict(d: Dictionary) -> void:
	mouse_sensitivity = d.get("mouse_sensitivity", mouse_sensitivity)
	fov_degrees = d.get("fov_degrees", fov_degrees)
	invert_y = d.get("invert_y", invert_y)
	master_volume_db = d.get("master_volume_db", master_volume_db)
	sfx_volume_db = d.get("sfx_volume_db", sfx_volume_db)
	music_volume_db = d.get("music_volume_db", music_volume_db)
