extends Node
class_name AudioManager

@onready var _bus_sfx := AudioServer.get_bus_index("SFX")
@onready var _bus_music := AudioServer.get_bus_index("Music")
@onready var _bus_ui := AudioServer.get_bus_index("UI")

func set_master_volume(db: float) -> void:
	AudioServer.set_bus_volume_db(0, db)

func set_sfx_volume(db: float) -> void:
	AudioServer.set_bus_volume_db(_bus_sfx, db)

func set_music_volume(db: float) -> void:
	AudioServer.set_bus_volume_db(_bus_music, db)

func set_ui_volume(db: float) -> void:
	AudioServer.set_bus_volume_db(_bus_ui, db)
