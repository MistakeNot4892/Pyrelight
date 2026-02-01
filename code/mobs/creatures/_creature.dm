/mob/creature
	color = "#966d4c"
	var/sing/bodytype/bodytype = /sing/bodytype/androgyne
	var/alist/sprite_accessories = alist()
	var/list/sprite_accessory_order

/mob/creature/proc/GetSpriteAccessoryCategories()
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

/mob/creature/Initialise()
	. = ..()
	ShowScreenElement(new /obj/screen/window(null, src, null, "Test Panel 1", 160, 80))
	ShowScreenElement(new /obj/screen/window(null, src, null, "Test Panel 2", 160, 80))

/mob/creature/RegenerateOverlays()

	current_overlays = alist()
	current_underlays = alist()

	var/list/category_layers = GetSpriteAccessoryCategories()
	to_log(json_encode(category_layers))
	for(var/acc_key,acc_value in sprite_accessories)
		for(var/spr_key,spr_value in acc_value)

			var/sing/sprite_accessory/acc = spr_key
			var/overlay_layer = category_layers.Find(sys_singletons.GetSingleton(acc.accessory_category), 1, length(category_layers)) || 1

			var/new_overlays  = acc.GetOverlays(src, icon_state, _color = spr_value)
			if(length(new_overlays))
				current_overlays[overlay_layer] ||= list()
				if(!current_overlays[overlay_layer])
					current_overlays[overlay_layer] = list()
				current_overlays[overlay_layer] |= new_overlays

			var/new_underlays = acc.GetUnderlays(src, icon_state, _color = spr_value)
			if(length(new_underlays))
				current_underlays[overlay_layer] ||= list()
				if(!current_underlays[overlay_layer])
					current_underlays[overlay_layer] = list()
				current_underlays[overlay_layer] |= new_underlays

/mob/creature/UpdateIcon(_update_overlays = TRUE, _regenerate_overlays = FALSE)
	var/sing/bodytype/body = GetBodytype()
	if(istype(body))
		icon       = body.icons[/sing/sprite_accessory_category/skin]
		icon_state = "walk"
	else
		icon       = initial(icon)
		icon_state = initial(icon_state)
	return ..()
