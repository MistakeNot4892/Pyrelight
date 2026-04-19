/client
	var/alist/keys_down = alist()

/client/verb/KeyDown(_key as text)
	set hidden = TRUE
	if(_key in keys_down)
		return FALSE
	keys_down[_key] = world.time
	to_log("[_key] down at [world.time]")
	return TRUE

/client/verb/KeyUp(_key as text)
	set hidden = TRUE
	if(!(_key in keys_down))
		return FALSE
	to_log("[_key] up at [keys_down[_key]]")
	keys_down -= _key

/client/verb/OnResize()
	set hidden = TRUE

/client/proc/CheckInputs()
	to_log("down: [jointext(keys_down, ", ")]")
