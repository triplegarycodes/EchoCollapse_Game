extends Node
class_name Time

var delta_time: float = 0.0
var fixed_delta_time: float = 0.0
var time_scale: float = 1.0

func _process(delta: float) -> void:
	delta_time = delta * time_scale

func _physics_process(delta: float) -> void:
	fixed_delta_time = delta * time_scale
