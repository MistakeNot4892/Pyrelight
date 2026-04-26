/sing/sprite_accessory_category/eyes
	name                      = "Eyes"
	desc                      = "eyes"
	accessory_root_type       = /sing/sprite_accessory/eyes
	default_accessory_type    = /sing/sprite_accessory/eyes/default
	default_layering_priority = 1

/sing/sprite_accessory/eyes
	abstract_type = /sing/sprite_accessory/eyes
	accessory_category = /sing/sprite_accessory_category/eyes
	suggested_colours = list(
		"#246fc5",
		"#195e16",
		"#494e2b",
		"#3b2908"
	)

/sing/sprite_accessory/eyes/GetOverlays(mob/_owner, _state, _color = "#ffffff")
	var/list/ret = ..()
	if(!length(ret))
		return null
	var/image/pupils = ret[1]
	var/image/whites = image(icon = pupils.icon, icon_state = "[pupils.icon_state]_whites", layer = layer)
	whites.plane = plane
	whites.appearance_flags |= RESET_COLOR
	ret.Insert(1, whites)
	return ret

/sing/sprite_accessory/eyes/default
	name = "eyes"
	uid = "sp_ac_eyes_default"
