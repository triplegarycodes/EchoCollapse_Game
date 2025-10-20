extends Node
class_name QualityManager

var presets: Dictionary = {}
var current: String = "high"

func _ready() -> void:
	_load_presets()
	apply(current)

func _load_presets() -> void:
	var file := FileAccess.open("res://resources/quality/presets.json", FileAccess.READ)
	if file:
		var txt := file.get_as_text()
		var data := JSON.parse_string(txt)
		if typeof(data) == TYPE_DICTIONARY:
			presets = data

func apply(preset_name: String) -> void:
	if not presets.has(preset_name):
		return
	current = preset_name
	var p: Dictionary = presets[preset_name]
	# Render scale
	if p.has("render_scale"):
		ProjectSettings.set_setting("rendering/scaling/3d_scale", p["render_scale"]) 
	# Shadows
	# Map string presets to shadow settings as needed
	# GI
	# AA
	EventBus.emit_safe("quality_changed", [preset_name])
