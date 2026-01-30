
/mob/creature/proc/ClearSpriteAccessories(_skip_update = TRUE)
	sprite_accessories = alist()
	if(!_skip_update)
		UpdateOverlays(_regenerate = TRUE)

/mob/creature/proc/AddSpriteAccessory(sing/sprite_accessory/_accessory, _color, _skip_update = FALSE)
	if(ispath(_accessory))
		_accessory = repo_singletons.GetSingleton(_accessory)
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
