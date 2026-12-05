/sing/keybind/admin
	abstract_type = /sing/keybind/admin
	associated_keys = list("F7")
	var/check_perms = PERMISSIONS_DEBUG

/sing/keybind/admin/InvokeBind(mob/_invoker, _key_state, _key_down_at, _ctrl_down, _alt_down, _shift_down)
	return _key_state == KEY_STATE_RELEASING && _invoker.client?.CheckAdminPermission(check_perms)

/sing/keybind/admin/dev_panel
	name = "Developer Panel"
	desc = "Open the developer panel."

/sing/keybind/admin/dev_panel/InvokeBind(mob/_invoker, _key_state, _key_down_at, _ctrl_down, _alt_down, _shift_down)
	if(..())
		_invoker.client.DevPanel()

/sing/keybind/admin/view_variables
	name = "View Variables"
	desc = "Open the View Variables panel for the next atom you click on."
	associated_keys = list("F8")

/sing/keybind/admin/view_variables/InvokeBind(mob/_invoker, _key_state, _key_down_at, _ctrl_down, _alt_down, _shift_down)
	if(..())
		_invoker.client.StartViewVars()

/sing/keybind/debug_record_macro
	name = "Debug Record Macro"
	desc = "Record the next macro."
	associated_keys = list("F9")

/sing/keybind/debug_record_macro/InvokeBind(mob/_invoker, _key_state, _key_down_at, _ctrl_down, _alt_down, _shift_down)
	if(!_invoker.client)
		return
	_invoker.client.recording_macro = !_invoker.client.recording_macro
	to_chat(_invoker, STYLE_NOTICE("You are [_invoker.client.recording_macro ? "now recording" : "no longer recording"] the next macro input."))
