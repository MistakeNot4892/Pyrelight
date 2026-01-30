/mob/creature
	color = "#966d4c"
	var/sing/bodytype/bodytype = /sing/bodytype/androgyne
	var/alist/sprite_accessories = alist()

/mob/creature/Initialise()
	. = ..()
	ShowScreenElement(new /obj/screen/window(null, src, null, "Test Panel 1", 160, 80))
	ShowScreenElement(new /obj/screen/window(null, src, null, "Test Panel 2", 160, 80))

/mob/creature/RegenerateOverlays()
	var/alist/new_overlays = alist()
	for(var/acc_key,acc_value in sprite_accessories)
		for(var/spr_key,spr_value in acc_value)
			var/sing/sprite_accessory/acc = spr_key
			new_overlays[acc.overlay_layer] ||= list()
			var/overlays = acc.GetOverlays(src, icon_state, _color = spr_value)
			if(length(overlays))
				if(!new_overlays[acc.overlay_layer])
					new_overlays[acc.overlay_layer] = list()
				new_overlays[acc.overlay_layer] |= overlays
	current_overlays = new_overlays

/mob/creature/UpdateIcon(_update_overlays = TRUE, _regenerate_overlays = FALSE)
	var/sing/bodytype/body = GetBodytype()
	if(istype(body))
		icon       = body.icons[/sing/sprite_accessory_category/skin]
		icon_state = "walk"
	else
		icon       = initial(icon)
		icon_state = initial(icon_state)
	return ..()
