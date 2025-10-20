extends Node
class_name SaveManager

const SAVE_PATH := "user://savegame.json"

func save_config(config: GameConfig) -> void:
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if not file: return
	file.store_string(JSON.stringify(config._to_dict()))

func load_config(config: GameConfig) -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		return
	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if not file: return
	var data = JSON.parse_string(file.get_as_text())
	if typeof(data) == TYPE_DICTIONARY:
		config._from_dict(data)
