/sing/sprite_accessory
	abstract_type = /sing/sprite_accessory
	var/name
	var/icon
	var/layer                  = FLOAT_LAYER
	var/plane                  = FLOAT_PLANE
	var/use_flags              = RESET_COLOR | RESET_TRANSFORM
	var/accessory_category
	var/list/suggested_colours = list(COLOR_WHITE)

/sing/sprite_accessory/proc/GetBodytypeIcon(sing/bodytype/_bodytype)
	return icon

/sing/sprite_accessory/proc/GetOverlays(mob/_owner, _state, _color = COLOR_WHITE)
	if(!accessory_category)
		return null
	var/use_icon = GetBodytypeIcon(_owner?.GetBodytype())
	if(!use_icon)
		return null
	var/image/overlay = image(icon = use_icon, icon_state = _state, layer = layer)
	if(plane != FLOAT_PLANE)
		overlay.plane = plane
	if(use_flags)
		overlay.appearance_flags |= use_flags
	if(_color && _color != COLOR_WHITE)
		overlay.color = _color
	return list(overlay)

// Currently unused - possibly useful for stuff that needs to have direction-based layering (wings, asymmetrical hair, etc)
/sing/sprite_accessory/proc/GetUnderlays(mob/_owner, _state, _color = COLOR_WHITE)
	return

/sing/sprite_accessory/proc/IsAvailableTo(sing/bodytype/_bodytype)
	return TRUE

/sing/sprite_accessory/proc/GetRandomColour()
	return pick(suggested_colours)

/proc/iterate_accessory(mob/physical/_critter, _acc_cat, _forward = TRUE)

	if(!istype(_critter))
		return
	var/sing/sprite_accessory_category/acc_cat = sys_singletons.GetSingleton(_acc_cat)
	if(!istype(acc_cat))
		return

	var/alist/current_accessories = _critter.sprite_accessories[_acc_cat]
	var/sing/sprite_accessory/current_acc
	var/current_color
	for(var/ch,cc in current_accessories)
		current_acc = ch
		current_color = cc
		break
	if(!istype(current_acc))
		to_chat(_critter, STYLE_WARNING("This mob doesn't have [acc_cat.desc]."))
		return

	var/list/accessories = _critter.bodytype.GetAvailableAccessories(_acc_cat)
	var/sing/sprite_accessory/next_acc = _forward ? next_in_list(current_acc, accessories) : prev_in_list(current_acc, accessories)
	if(!istype(next_acc))
		next_acc = pick(accessories)
	_critter.SetSpriteAccessory(next_acc, current_color)

/client/verb/debug_next_hair()
	set name = "Next Hair Debug"
	set category = "Debug"
	set src = usr
	iterate_accessory(mob, /sing/sprite_accessory_category/hair)

/client/verb/debug_prev_hair()
	set name = "Previous Hair Debug"
	set category = "Debug"
	set src = usr
	iterate_accessory(mob, /sing/sprite_accessory_category/hair, _forward = FALSE)

/client/verb/debug_next_hair_acc()
	set name = "Next Hair Accessory Debug"
	set category = "Debug"
	set src = usr
	iterate_accessory(mob, /sing/sprite_accessory_category/hair_accessory)

/client/verb/debug_prev_hair_acc()
	set name = "Previous Hair Accessory Debug"
	set category = "Debug"
	set src = usr
	iterate_accessory(mob, /sing/sprite_accessory_category/hair_accessory, _forward = FALSE)
