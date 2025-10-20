extends Node
class_name InputManager

const ACTION_LOOK_X := "look_x"
const ACTION_LOOK_Y := "look_y"
const ACTION_MOVE_FORWARD := "move_forward"
const ACTION_MOVE_BACK := "move_back"
const ACTION_MOVE_LEFT := "move_left"
const ACTION_MOVE_RIGHT := "move_right"
const ACTION_JUMP := "jump"
const ACTION_SPRINT := "sprint"
const ACTION_CROUCH := "crouch"
const ACTION_FIRE := "fire"
const ACTION_AIM := "aim"
const ACTION_RELOAD := "reload"
const ACTION_INTERACT := "interact"
const ACTION_PAUSE := "pause"

func is_aiming() -> bool:
	return Input.is_action_pressed(ACTION_AIM)

func is_firing() -> bool:
	return Input.is_action_pressed(ACTION_FIRE)

func was_fired() -> bool:
	return Input.is_action_just_pressed(ACTION_FIRE)

func is_sprinting() -> bool:
	return Input.is_action_pressed(ACTION_SPRINT)

func was_reloaded() -> bool:
	return Input.is_action_just_pressed(ACTION_RELOAD)

func look_vector() -> Vector2:
	return Vector2(
		Input.get_action_strength(ACTION_LOOK_X),
		Input.get_action_strength(ACTION_LOOK_Y)
	)

func move_vector() -> Vector2:
	var x := Input.get_action_strength(ACTION_MOVE_RIGHT) - Input.get_action_strength(ACTION_MOVE_LEFT)
	var y := Input.get_action_strength(ACTION_MOVE_FORWARD) - Input.get_action_strength(ACTION_MOVE_BACK)
	return Vector2(x, y).normalized()
