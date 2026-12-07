var/global/alist/cached_icon_states = alist()

/proc/check_state_in_icon(_icon_state, _icon)

	// Generate our cache.
	if(!cached_icon_states[_icon])
		cached_icon_states[_icon] = alist()
		for(var/state in icon_states(_icon))
			cached_icon_states[_icon][_icon_state] = TRUE

	// Check the cache.
	return cached_icon_states[_icon][_icon_state]

// Temp function prior to proper overlay iteration and flattening.
var/global/alist/_flattened_icon_cache = alist()
/proc/get_flattened_icon(atom/_flatten, _flat_state)
	if(!_flat_state)
		_flat_state = _flatten.icon_state
	var/cache_key = jointext(list(_flatten.type, _flatten.color, _flat_state), null) // TODO: overlays
	. = global._flattened_icon_cache[cache_key]
	if(!.)
		var/icon/flattened = icon(_flatten.icon, _flat_state)
		if(_flatten.color)
			flattened.Blend(_flatten.color, ICON_MULTIPLY) // TODO: check atom blend mode
		global._flattened_icon_cache[cache_key] = flattened
		return flattened
