extends Node

# Persisted settings with safe defaults
var mouse_sensitivity: float = 0.12
var invert_y: bool = false
var master_volume_db: float = -2.0

func apply() -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), master_volume_db)
