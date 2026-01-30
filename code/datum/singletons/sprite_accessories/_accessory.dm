/sing/sprite_accessory
	abstract_type = /sing/sprite_accessory
	var/name
	var/layer = FLOAT_LAYER
	var/plane = FLOAT_PLANE
	var/overlay_layer = 1
	var/use_flags = RESET_COLOR | RESET_TRANSFORM
	var/accessory_category

/sing/sprite_accessory/proc/GetOverlays(mob/_owner, _state, _color = COLOR_WHITE)
	if(!accessory_category)
		return null
	var/sing/bodytype/bodytype = _owner?.GetBodytype()
	if(!istype(bodytype) || !(accessory_category in bodytype.icons))
		return null
	var/image/overlay = image(icon = bodytype.icons[accessory_category], icon_state = _state, layer = layer)
	if(plane != FLOAT_PLANE)
		overlay.plane = plane
	if(use_flags)
		overlay.appearance_flags |= use_flags
	if(_color && _color != COLOR_WHITE)
		overlay.color = _color
	return list(overlay)
