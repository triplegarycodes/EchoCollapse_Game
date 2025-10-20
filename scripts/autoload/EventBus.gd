extends Node
class_name EventBus

signal game_paused_changed(is_paused)
signal quality_changed(preset)
signal weapon_fired(weapon, origin, direction)
signal damage_applied(target, amount, hit_info)
signal scene_changed(path)

func emit_safe(sig: StringName, args: Array = []):
	if has_signal(sig):
		emit_signal(sig, *args)
