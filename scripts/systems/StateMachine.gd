extends Node
class_name StateMachine

var _states: Dictionary = {}
var _current: String = ""

func add_state(name: String, state: Node) -> void:
	_states[name] = state
	state.set_process(false)

func set_state(name: String) -> void:
	if _current == name:
		return
	if _current != "" and _states.has(_current):
		_states[_current].set_process(false)
	_current = name
	if _states.has(_current):
		_states[_current].set_process(true)

func get_state() -> String:
	return _current
