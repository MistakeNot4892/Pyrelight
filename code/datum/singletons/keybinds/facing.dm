/sing/keybind/facing
	abstract_type = /sing/keybind/facing
	modifier_ctrl = TRUE
	var/face_dir

/sing/keybind/facing/InvokeBind(mob/_invoker, _key_state, _key_down_at, _ctrl_down, _alt_down, _shift_down)
	_invoker.SetDir(face_dir)

/sing/keybind/facing/up
	name = "Face Up"
	desc = "Attempts to face the character upwards."
	face_dir = ISO_NORTH
	associated_keys = list("North", "W", "Numpad8")

/sing/keybind/facing/down
	name = "Face Down"
	desc = "Attempts to face the character downwards."
	face_dir = ISO_SOUTH
	associated_keys = list("South", "S", "Numpad2")

/sing/keybind/facing/left
	name = "Face Left"
	desc = "Attempts to face the character leftward."
	face_dir = ISO_WEST
	associated_keys = list("West", "A", "Numpad4")

/sing/keybind/facing/right
	name = "Face Right"
	desc = "Attempts to face the character rightward."
	face_dir = ISO_EAST
	associated_keys = list("East", "D", "Numpad6")

/sing/keybind/facing/up_left
	name = "Face Up And Left"
	desc = "Attempts to face the character up and leftwards."
	face_dir = ISO_NORTHWEST
	associated_keys = list("Northwest", "Numpad7")

/sing/keybind/facing/up_right
	name = "Face Up And Right"
	desc = "Attempts to face the character up and rightwards."
	face_dir = ISO_NORTHEAST
	associated_keys = list("Northeast", "Numpad9")

/sing/keybind/facing/down_left
	name = "Face Down And Left"
	desc = "Attempts to face the character down and leftwards."
	face_dir = ISO_SOUTHWEST
	associated_keys = list("Southwest", "Numpad1")

/sing/keybind/facing/down_right
	name = "Face Down And Right"
	desc = "Attempts to face the character down and rightwards."
	face_dir = ISO_SOUTHEAST
	associated_keys = list("Southeast", "Numpad3")
