/client

	var/recording_macro = FALSE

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
	if(!(_key in keys_down))
		keys_down[_key] = KEY_STATE_PRESSING
		keys_down_at[_key] = world.time
	return TRUE

/client/verb/KeyUp(_key as text)
	set hidden = TRUE
	keys_down[_key] = KEY_STATE_RELEASING

	var/static/list/modifier_keys = list("Ctrl", "Alt")
	var/sing/keybind/rec_macro = RESOLVE_TO_SINGLETON(/sing/keybind/debug_record_macro)
	if(recording_macro && !(_key in modifier_keys) && !(_key in rec_macro.associated_keys))
		to_chat(src, STYLE_NOTICE("Last input macro+modifiers: [json_encode(keys_down)]"))
		recording_macro = FALSE

/client/proc/CheckInputs()

	// Invoke any keybinds for this key.	

	var/ctrl_down  = ("Ctrl"  in keys_down)
	var/alt_down   = ("Alt"   in keys_down)
	var/shift_down = ("Shift" in keys_down)

	for(var/keydown in keys_down)
		var/list/functions = keybinds[keydown]
		if(!length(functions))
			continue
		for(var/sing/keybind/bind as anything in functions)
			if(!isnull(bind.modifier_ctrl) && bind.modifier_ctrl != ctrl_down)
				continue
			if(!isnull(bind.modifier_alt) && bind.modifier_alt != alt_down)
				continue
			if(!isnull(bind.required_key_state) && keys_down[keydown] != bind.required_key_state)
				continue
			bind.InvokeBind(mob, keys_down[keydown], keys_down_at[keydown], ctrl_down, alt_down, shift_down)

	// Update our key states.
	for(var/keydown in keys_down)
		var/key_state = keys_down[keydown]
		if(key_state == KEY_STATE_PRESSING)
			keys_down[keydown] = KEY_STATE_DOWN
		else if(key_state == KEY_STATE_RELEASING)
			keys_down -= keydown
