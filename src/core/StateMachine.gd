extends Node

class_name StateMachine

var states: Dictionary = {}
var current_state: String = ""

func add_state(name: String, node: Node) -> void:
	states[name] = node

func transition_to(name: String) -> void:
	if current_state == name:
		return
	if current_state != "" and states.has(current_state) and states[current_state].has_method("exit_state"):
		states[current_state].exit_state()
	current_state = name
	if states.has(current_state) and states[current_state].has_method("enter_state"):
		states[current_state].enter_state()

func update(delta: float) -> void:
	if current_state != "" and states.has(current_state) and states[current_state].has_method("update_state"):
		states[current_state].update_state(delta)
