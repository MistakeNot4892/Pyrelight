/mob/creature
	color = "#966d4c"
	var/sing/bodytype/bodytype = /sing/bodytype/androgyne
	var/alist/sprite_accessories = alist()

/mob/creature/Initialise()
	. = ..()
	color = "#795a3d"

	ShowScreenElement(new /obj/screen/window(null, src, null, "Test Panel", 160, 80))

	SetBodytype(bodytype, _skip_update = TRUE)
	UpdateIcon(_update_overlays = FALSE)
	AddSpriteAccessory(pick(repo_singletons.GetSingletonsOfType(/sing/sprite_accessory/eyes)), "#ff0000", _skip_update = TRUE)
	AddSpriteAccessory(pick(repo_singletons.GetSingletonsOfType(/sing/sprite_accessory/head/hair)), "#00ff00", _skip_update = TRUE)
	AddSpriteAccessory(pick(repo_singletons.GetSingletonsOfType(/sing/sprite_accessory/head/hair_accessory)), "#0000ff", _skip_update = TRUE)
	UpdateOverlays(_regenerate = TRUE)

/mob/creature/RegenerateOverlays()
	var/alist/new_overlays = alist()
	for(var/acc_key,acc_value in sprite_accessories)
		for(var/spr_key,spr_value in acc_value)
			var/sing/sprite_accessory/acc = spr_key
			new_overlays[acc.icon_key] ||= list()
			var/overlays = acc.GetOverlays(src, icon_state, _color = spr_value)
			if(length(overlays))
				if(!new_overlays[acc.overlay_layer])
					new_overlays[acc.overlay_layer] = list()
				new_overlays[acc.overlay_layer] |= overlays
	current_overlays = new_overlays

/mob/creature/UpdateIcon(_update_overlays = TRUE, _regenerate_overlays = FALSE)
	var/sing/bodytype/body = GetBodytype()
	if(istype(body))
		icon       = body.icons[/sing/bodytype::BT_ICON_BODY]
		icon_state = "walk"
	else
		icon       = initial(icon)
		icon_state = initial(icon_state)
	return ..()

/mob/creature/proc/AddSpriteAccessory(sing/sprite_accessory/_accessory, _color, _skip_update = FALSE)
	if(ispath(_accessory))
		_accessory = repo_singletons.GetSingleton(_accessory)
	if(!istype(_accessory) || !_accessory.icon_key)
		return FALSE
	var/alist/current = sprite_accessories[_accessory.icon_key]
	if(!current)
		current = alist()
		sprite_accessories[_accessory.icon_key] = current
	if(!(_accessory in current) || _accessory[current] != _color)
		current[_accessory] = _color
		if(!_skip_update)
			UpdateOverlays(_regenerate = TRUE)
		return TRUE
	return FALSE

/mob/creature/GetBodytype()
	if(!istype(bodytype))
		SetBodytype(bodytype)
	return bodytype

/mob/creature/proc/SetBodytype(_bodytype, _skip_update = FALSE)
	var/sing/bodytype/new_bodytype = ispath(_bodytype) ? repo_singletons.GetSingleton(_bodytype) : _bodytype
	if(!istype(new_bodytype))
		new_bodytype = repo_singletons.GetSingleton(initial(bodytype) || /sing/bodytype/androgyne)
	if(bodytype != new_bodytype)
		bodytype = new_bodytype
		pixel_w = bodytype.offset_x
		pixel_z = bodytype.offset_y
		if(!_skip_update)
			UpdateIcon()
		return TRUE
	return FALSE
