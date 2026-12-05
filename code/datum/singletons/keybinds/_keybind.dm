/sing/keybind
	abstract_type = /sing/keybind
	var/name
	var/desc
	var/list/associated_keys
	var/modifier_ctrl
	var/modifier_alt
	var/required_key_state = KEY_STATE_RELEASING

/sing/keybind/proc/InvokeBind(mob/_invoker, _key_state, _key_down_at, _ctrl_down, _alt_down, _shift_down)
	return
