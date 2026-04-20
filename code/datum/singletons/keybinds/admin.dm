/sing/keybind/admin
	abstract_type = /sing/keybind/admin
	associated_keys = list("F7")
	var/check_perms = PERMISSIONS_DEBUG

/sing/keybind/admin/Invoke(mob/_invoker, _key_state, _key_down_at)
	return _key_state == KEY_STATE_RELEASING && _invoker.client?.CheckAdminPermission(check_perms)

/sing/keybind/admin/dev_panel
	name = "Developer Panel"
	desc = "Open the developer panel."

/sing/keybind/admin/dev_panel/Invoke(mob/_invoker, _key_state, _key_down_at)
	if(..())
		_invoker.client.DevPanel()

/sing/keybind/admin/view_variables
	name = "View Variables"
	desc = "Open the View Variables panel for the next atom you click on."
	associated_keys = list("F8")

/sing/keybind/admin/view_variables/Invoke(mob/_invoker, _key_state, _key_down_at)
	if(..())
		_invoker.client.StartViewVars()
