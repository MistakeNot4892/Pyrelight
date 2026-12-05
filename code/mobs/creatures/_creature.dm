/mob/creature
	color = "#966d4c"
	var/verbose_desc
	var/obj/screen/hotbar/hotbar
	var/obj/screen/inventory/inventory

/mob/creature/GetExaminedStrings(mob/_viewer, _distance)
	. = ..()
	if(verbose_desc)
		LAZYADD(., "<br>")
		LAZYADD(., STYLE_NOTICE(verbose_desc))
		LAZYADD(., "<hr>")

/mob/creature/Initialise(atom/_loc, _mat)
	hotbar = new(null, null, src)
	LAZYDISTINCTADD(screen_elements, hotbar)
	inventory = new(null, null, src)
	LAZYDISTINCTADD(screen_elements, inventory)
	. = ..()

/mob/creature/Dispose()
	DISPOSE_NULL(hotbar)
	DISPOSE_NULL(inventory)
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
	to_chat(show_to, STYLE_NOTICE("Current stats for \the [GetName(show_to, _skip_article = TRUE)]"))
	for(var/sing/mob_stat/stat as anything in sys_singletons.GetSingletonsOfType(/sing/mob_stat))
		to_chat(show_to, STYLE_NOTICE("[stat.name]: [GetStat(stat)]"))

/mob/creature/PutInInventory(atom/movable/_collecting, _silent, obj/screen/inventory_slot/_slot)
	if(!istype(_collecting))
		return FALSE

	var/obj/item/stack/stack = _collecting
	var/merged_amount = 0
	var/original_name = _collecting.GetName()
	if(isnull(_slot))

		// See if we can merge our stack into an existing stack.
		if(istype(stack))
			for(var/obj/screen/inventory_slot/inv in inventory?.inv_boxes)
				if(!inv.holding?.IsStackable())
					continue
				var/last_amount = stack.amount
				if(stack.TryCombine(inv.holding))
					merged_amount += (last_amount - stack.amount)
					// We have managed to get all our crap into the slot, hurrah
					if(DISPOSED(stack) || stack.amount <= 0)
						break

		for(var/obj/screen/inventory_slot/inv in inventory?.inv_boxes)
			if(!inv.holding)
				_slot = inv
				break

	else if(istype(stack) && _slot.holding?.IsStackable())
		var/last_amount = stack.amount
		if(stack.TryCombine(_slot.holding))
			merged_amount += last_amount = stack.amount

	if(istype(stack) && (DISPOSED(stack) || stack.amount <= 0))
		if(!_silent)
			ShowNearby(STYLE_NOTICE("\The [GetName()] picks up [original_name]."))
		return TRUE

	if(merged_amount > 0 && !_silent)
		to_chat(src, STYLE_NOTICE("You combine [merged_amount] [merged_amount == 1 ? stack.single_name : stack.plural_name] into existing stacks."))

	if(!_slot || _slot.holding)
		return FALSE

	. = TRUE
	_slot.SetHolding(_collecting)
	_collecting.ForceMove(src)
	if(!_silent)
		ShowNearby(STYLE_NOTICE("\The [GetName()] picks up [original_name]."))
	_collecting.Collected(src)

/mob/creature/DropFromInventory(atom/movable/_dropping, _silent)
	if(!istype(_dropping))
		return FALSE
	for(var/obj/screen/inventory_slot/inv in inventory?.inv_boxes)
		if(inv.holding == _dropping)
			. = TRUE
			inv.SetHolding(null)
			_dropping.DropInto(loc)
			break
	if(.)
		if(!_silent)
			ShowNearby(STYLE_NOTICE("\The [GetName()] drops [_dropping.GetName()]."))
		_dropping.Dropped(src)
