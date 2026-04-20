var/global/alist/cached_icon_states = alist()

/proc/check_state_in_icon(_icon_state, _icon)

	// Generate our cache.
	if(!cached_icon_states[_icon])
		cached_icon_states[_icon] = alist()
		for(var/state in icon_states(_icon))
			cached_icon_states[_icon][_icon_state] = TRUE

	// Check the cache.
	return cached_icon_states[_icon][_icon_state]
