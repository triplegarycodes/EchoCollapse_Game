extends Node

signal level_loaded(scene_path)
signal game_paused_changed(paused)

var is_paused: bool = false setget set_paused

func _ready() -> void:
	Engine.max_fps = 0
	set_process(true)

func set_paused(value: bool) -> void:
	is_paused = value
	get_tree().paused = value
	emit_signal("game_paused_changed", value)

func on_level_loaded(scene_path: String) -> void:
	emit_signal("level_loaded", scene_path)
