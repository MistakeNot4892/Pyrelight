/client
	var/alist/keys_down    = alist()
	var/alist/keys_down_at = alist()
	var/alist/keybinds     = alist()

	var/next_click
	var/list/last_click

	var/datum/input_handler/input_handler

/client/Click(object,location,control,params)
	last_click = params2list(params)
	if(world.time > next_click)
		next_click = world.time + 1
		input_handler.OnClick(object, location, control, params)

/client/proc/SetupKeybinds()
	for(var/sing/keybind/key in sys_singletons.GetSingletonsOfType(/sing/keybind))
		for(var/key_to_bind in key.associated_keys) // TODO: save keybind/mapping to client and insert here.
			LAZYDISTINCTADD(keybinds[key_to_bind], key)

/client/verb/KeyDown(_key as text)
	set hidden = TRUE
	keys_down[_key] = KEY_STATE_PRESSING
	keys_down_at[_key] = world.time
	return TRUE

/client/verb/KeyUp(_key as text)
	set hidden = TRUE
	keys_down[_key] = KEY_STATE_RELEASING


/client/proc/CheckInputs()

	// Invoke any keybinds for this key.	
	for(var/keydown in keys_down)
		var/list/functions = keybinds[keydown]
		if(!length(functions))
			continue
		for(var/sing/keybind/bind as anything in functions)
			bind.Invoke(mob, keys_down[keydown], keys_down_at[keydown])

	// Update our key states.
	for(var/keydown in keys_down)
		var/key_state = keys_down[keydown]
		if(key_state == KEY_STATE_PRESSING)
			keys_down[keydown] = KEY_STATE_DOWN
		else if(key_state == KEY_STATE_RELEASING)
			keys_down -= keydown
