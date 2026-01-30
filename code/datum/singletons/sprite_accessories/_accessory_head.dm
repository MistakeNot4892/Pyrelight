/sing/sprite_accessory/head
	abstract_type = /sing/sprite_accessory/head
	overlay_layer = 3
	var/icon_state

/sing/sprite_accessory/head/GetOverlays(mob/_owner, _state, _color = "#ffffff")
	if(!icon_state)
		return null
	_state = "[_state]_[icon_state]"
	return ..()
