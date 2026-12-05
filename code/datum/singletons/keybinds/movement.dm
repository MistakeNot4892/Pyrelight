/sing/keybind/movement
	abstract_type = /sing/keybind/movement
	modifier_ctrl = FALSE
	required_key_state = KEY_STATE_DOWN
	var/move_dir

/sing/keybind/movement/InvokeBind(mob/_invoker, _key_state, _key_down_at, _ctrl_down, _alt_down, _shift_down)
	_invoker.TryMove(move_dir, _invoker, _shift_down)

/sing/keybind/movement/up
	name = "Move Up"
	desc = "Attempts to move the character or UI element upwards."
	move_dir = ISO_NORTH
	associated_keys = list("North", "W", "Numpad8")

/sing/keybind/movement/down
	name = "Move Down"
	desc = "Attempts to move the character or UI element downwards."
	move_dir = ISO_SOUTH
	associated_keys = list("South", "S", "Numpad2")

/sing/keybind/movement/left
	name = "Move Left"
	desc = "Attempts to move the character or UI element leftward."
	move_dir = ISO_WEST
	associated_keys = list("West", "A", "Numpad4")

/sing/keybind/movement/right
	name = "Move Right"
	desc = "Attempts to move the character or UI element rightward."
	move_dir = ISO_EAST
	associated_keys = list("East", "D", "Numpad6")

/sing/keybind/movement/up_left
	name = "Move Up And Left"
	desc = "Attempts to move the character or UI element up and leftwards."
	move_dir = ISO_NORTHWEST
	associated_keys = list("Northwest", "Numpad7")

/sing/keybind/movement/up_right
	name = "Move Up And Right"
	desc = "Attempts to move the character or UI element up and rightwards."
	move_dir = ISO_NORTHEAST
	associated_keys = list("Northeast", "Numpad9")

/sing/keybind/movement/down_left
	name = "Move Down And Left"
	desc = "Attempts to move the character or UI element down and leftwards."
	move_dir = ISO_SOUTHWEST
	associated_keys = list("Southwest", "Numpad1")

/sing/keybind/movement/down_right
	name = "Move Down And Right"
	desc = "Attempts to move the character or UI element down and rightwards."
	move_dir = ISO_SOUTHEAST
	associated_keys = list("Southeast", "Numpad3")
