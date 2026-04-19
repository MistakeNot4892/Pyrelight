/sing/keybind/movement
	abstract_type = /sing/keybind/movement
	var/move_dir

/sing/keybind/movement/Invoke(mob/_invoker, _key_state, _key_down_at)
	to_log("moving - [name] - [_key_state]")
	_invoker.TryMove(move_dir, _invoker)

/sing/keybind/movement/up
	name = "Move Up"
	desc = "Attempts to move the character or UI element upwards."
	move_dir = NORTH
	associated_keys = list("North", "W")

/sing/keybind/movement/down
	name = "Move Down"
	desc = "Attempts to move the character or UI element downwards."
	move_dir = SOUTH
	associated_keys = list("South", "S")

/sing/keybind/movement/left
	name = "Move Left"
	desc = "Attempts to move the character or UI element leftward."
	move_dir = WEST
	associated_keys = list("West", "A")

/sing/keybind/movement/right
	name = "Move Right"
	desc = "Attempts to move the character or UI element rightward."
	move_dir = EAST
	associated_keys = list("East", "D")
