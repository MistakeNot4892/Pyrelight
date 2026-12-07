/mob/physical
	var/alist/sprite_accessories = alist()
	var/list/sprite_accessory_order

/mob/physical/proc/GetSpriteAccessoryCategories()
	if(sprite_accessory_order)
		return sprite_accessory_order
	var/static/list/_accessory_order
	if(!_accessory_order)
		_accessory_order = list()
		for(var/sing/sprite_accessory_category/cat as anything in sys_singletons.GetSingletonsOfType(/sing/sprite_accessory_category))
			if(!cat.render_on_character)
				continue
			_accessory_order += cat
	return _accessory_order

/mob/physical/proc/ClearSpriteAccessories(_skip_update = TRUE)
	sprite_accessories = alist()
	if(!_skip_update)
		UpdateOverlays(_regenerate = TRUE)

/mob/physical/proc/SetSpriteAccessory(sing/sprite_accessory/_accessory, _color, _skip_update = FALSE)
	ClearSpriteAccessory(_accessory, _skip_update = TRUE)
	return AddSpriteAccessory(_accessory, _color, _skip_update = _skip_update)

/mob/physical/proc/ClearSpriteAccessory(sing/sprite_accessory/_accessory, _skip_update = TRUE)
	if(ispath(_accessory))
		_accessory = sys_singletons.GetSingleton(_accessory)
	if(!istype(_accessory) || !_accessory.accessory_category)
		return FALSE
	var/alist/current = sprite_accessories[_accessory.accessory_category]
	if(current)
		current = alist()
		sprite_accessories[_accessory.accessory_category] = current
		if(!_skip_update)
			UpdateOverlays(_regenerate = TRUE)
		return TRUE
	return FALSE

/mob/physical/proc/AddSpriteAccessory(sing/sprite_accessory/_accessory, _color, _skip_update = FALSE)
	if(ispath(_accessory))
		_accessory = sys_singletons.GetSingleton(_accessory)
	if(!istype(_accessory) || !_accessory.accessory_category)
		return FALSE
	var/alist/current = sprite_accessories[_accessory.accessory_category]
	if(!current)
		current = alist()
		sprite_accessories[_accessory.accessory_category] = current
	if(!(_accessory in current) || _accessory[current] != _color)
		current[_accessory] = _color
		if(!_skip_update)
			UpdateOverlays(_regenerate = TRUE)
		return TRUE
	return FALSE
