extends Node

const SAVE_PATH := "user://savegame.save"

var data := {
	"graphics": {},
	"audio": {},
	"controls": {}
}

func save() -> void:
	var f := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if f:
		f.store_var(data)

func load_or_default() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		return
	var f := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if f:
		data = f.get_var()
