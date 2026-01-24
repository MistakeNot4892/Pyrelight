/sing/sprite_accessory
	abstract_type = /sing/sprite_accessory
	var/name
	var/icon_key // not /icon, but a /sing/bodytype:BT_ICON_FOO value
	var/layer = FLOAT_LAYER
	var/plane = FLOAT_PLANE
	var/overlay_layer = 1
	var/use_flags = RESET_COLOR | RESET_TRANSFORM

/sing/sprite_accessory/proc/GetOverlays(mob/_owner, _state, _color = COLOR_WHITE)
	if(!icon_key)
		return null
	var/sing/bodytype/bodytype = _owner?.GetBodytype()
	if(!istype(bodytype) || !(icon_key in bodytype.icons))
		return null
	var/image/overlay = image(icon = bodytype.icons[icon_key], icon_state = _state, layer = layer)
	if(plane != FLOAT_PLANE)
		overlay.plane = plane
	if(use_flags)
		overlay.appearance_flags |= use_flags
	if(_color && _color != COLOR_WHITE)
		overlay.color = _color
	return list(overlay)
