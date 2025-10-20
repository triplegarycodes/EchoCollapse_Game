extends CanvasLayer
class_name DebugOverlay

@onready var _label := Label.new()
var _frame_count := 0
var _time_accum := 0.0

func _ready() -> void:
	_label.name = "PerfLabel"
	_label.theme_type_variation = "MonoLabel"
	_label.set_anchors_preset(Control.PRESET_TOP_LEFT)
	_label.position = Vector2(8, 8)
	add_child(_label)
	set_process(true)

func _process(delta: float) -> void:
	_frame_count += 1
	_time_accum += delta
	if _time_accum >= 0.25:
		var fps := int(_frame_count / _time_accum)
		_label.text = "FPS: %s" % fps
		_frame_count = 0
		_time_accum = 0.0
