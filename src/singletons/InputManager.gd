extends Node

# Centralized runtime InputMap setup and query helpers
const DEFAULT_ACTIONS := {
	"move_forward": [KEY_W],
	"move_backward": [KEY_S],
	"move_left": [KEY_A],
	"move_right": [KEY_D],
	"jump": [KEY_SPACE],
	"crouch": [KEY_CTRL],
	"sprint": [KEY_SHIFT],
	"interact": [KEY_E],
	"fire": [MOUSE_BUTTON_LEFT],
	"aim": [MOUSE_BUTTON_RIGHT],
	"reload": [KEY_R],
	"pause": [KEY_ESCAPE]
}

func _ready() -> void:
	_setup_actions()
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _setup_actions() -> void:
	for action in DEFAULT_ACTIONS.keys():
		if not InputMap.has_action(action):
			InputMap.add_action(action)
		for ev in DEFAULT_ACTIONS[action]:
			var event: InputEvent
			if typeof(ev) == TYPE_INT:
				if ev in [MOUSE_BUTTON_LEFT, MOUSE_BUTTON_RIGHT, MOUSE_BUTTON_MIDDLE]:
					event = InputEventMouseButton.new()
					event.button_index = ev
				else:
					event = InputEventKey.new()
					event.physical_keycode = ev
			InputMap.action_add_event(action, event)

func is_pressed(action: String) -> bool:
	return Input.is_action_pressed(action)

func is_just_pressed(action: String) -> bool:
	return Input.is_action_just_pressed(action)

func is_just_released(action: String) -> bool:
	return Input.is_action_just_released(action)
