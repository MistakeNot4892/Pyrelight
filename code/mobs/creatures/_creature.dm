/mob/creature
	color = "#966d4c"
	var/obj/abstract/hotbar/hotbar

/mob/creature/Initialise(atom/_loc, _mat)
	hotbar = new(null, null, src)
	LAZYDISTINCTADD(screen_elements, hotbar)
	. = ..()

/mob/creature/Dispose()
	DISPOSE_NULL(hotbar)
	return ..()

/mob/creature/RegenerateOverlays()

	current_overlays = alist()
	current_underlays = alist()

	var/list/category_layers = GetSpriteAccessoryCategories()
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
		icon       = body.body_icon
		icon_state = "walk"
	else
		icon       = initial(icon)
		icon_state = initial(icon_state)
	return ..()

/mob/creature/proc/GetInitiativeScore()
	return 1

/mob/creature/ShowStats(mob/show_to)
	to_chat(show_to, STYLE_NOTICE("Current stats for \the [GetName(show_to)]"))
	for(var/sing/mob_stat/stat as anything in sys_singletons.GetSingletonsOfType(/sing/mob_stat))
		to_chat(show_to, STYLE_NOTICE("[stat.name]: [GetStat(stat)]"))
