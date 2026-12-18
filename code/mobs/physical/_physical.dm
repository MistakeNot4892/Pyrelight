// Physical as opposed to virtual or unsimulated (observers, listeners, etc)
/mob/physical
	color = "#966d4c"
	skill_list = /datum/interface/skill_list

	var/verbose_desc
	var/obj/screen/bar/abilities/hotbar
	var/obj/screen/bar/menu/menu

/mob/physical/GetExaminedStrings(mob/_viewer, _distance)
	. = ..()
	if(verbose_desc)
		LAZYADD(., "<br>")
		LAZYADD(., STYLE_NOTICE(verbose_desc))
		LAZYADD(., "<hr>")

/mob/physical/Initialise(atom/_loc, _mat)
	hotbar = new(null, null, src)
	LAZYADD(screen_elements, hotbar)
	menu = new(null, null, src)
	LAZYADD(screen_elements, menu)
	. = ..()

/mob/physical/Dispose()
	DISPOSE_NULL(hotbar)
	DISPOSE_NULL(inventory)
	return ..()

/mob/physical/RegenerateOverlays()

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

/mob/physical/UpdateIcon(_update_overlays = TRUE, _regenerate_overlays = FALSE)
	var/sing/bodytype/body = GetBodytype()
	if(istype(body))
		icon       = body.body_icon
		icon_state = "walk"
	else
		icon       = initial(icon)
		icon_state = initial(icon_state)
	return ..()

/mob/physical/proc/GetInitiativeScore()
	return 1

/mob/physical/ShowStats(mob/show_to)
	to_chat(show_to, STYLE_NOTICE("Current stats for \the [GetName(show_to, _skip_article = TRUE)]"))
	for(var/sing/mob_stat/stat as anything in sys_singletons.GetSingletonsOfType(/sing/mob_stat))
		to_chat(show_to, STYLE_NOTICE("[stat.name]: [GetStat(stat)]"))

/mob/physical/PutInInventory(atom/movable/_collecting, _silent, obj/abstract/inv_slot/_slot)

	if(!istype(_collecting) || _slot?.locked)
		return FALSE

	var/merged_amount = 0
	var/original_name = _collecting.GetName()
	if(isnull(_slot))
		// See if we can merge our stack into an existing stack.
		if(_collecting.IsStackable())
			for(var/obj/abstract/inv_slot/inv_slot in inventory?.master?.inv_boxes)
				if(!inv_slot.holding?.IsStackable() || inv_slot.locked)
					continue
				var/last_amount = _collecting.GetAmount()
				if(_collecting.TryCombine(inv_slot.holding))
					merged_amount += (last_amount - _collecting.GetAmount())
					// We have managed to get all our crap into the slot, hurrah
					if(DISPOSED(_collecting) || _collecting.GetAmount() <= 0)
						break
		_slot = inventory.GetFreeInventorySlot()

	else if(istype(_collecting) && _collecting.IsStackable() && _slot.holding?.IsStackable())
		var/last_amount = _collecting.GetAmount()
		if(_collecting.TryCombine(_slot.holding))
			merged_amount += last_amount - _collecting.GetAmount()

	if(istype(_collecting) && (DISPOSED(_collecting) || _collecting.GetAmount() <= 0))
		if(!_silent)
			ShowNearby(
				STYLE_NOTICE("You pick up [original_name]."),
				STYLE_NOTICE("\The [GetName()] picks up [original_name].")
			)
		return TRUE

	if(merged_amount > 0 && !_silent && istype(_collecting, /obj/item))
		var/obj/item/collected = _collecting
		to_chat(src, STYLE_NOTICE("You combine [merged_amount] [merged_amount == 1 ? collected.single_name : collected.plural_name] into existing stacks."))

	if((!_slot || _slot.holding) && !_silent)
		to_chat(src, STYLE_WARNING("Your inventory is full!"))
		return FALSE

	. = TRUE
	var/last_loc = _collecting.loc
	_slot.SetHolding(_collecting)
	_collecting.ForceMove(src)
	_collecting.Collected(src)
	if(!_silent)
		_slot.holding.AnnounceInventoryChange(src, last_loc)

/mob/physical/DropFromInventory(atom/movable/_dropping, _silent)
	
	if(!istype(_dropping))
		return FALSE

	for(var/obj/abstract/inv_slot/inv_slot in inventory?.master?.inv_boxes)
		if(inv_slot.holding == _dropping)
			inv_slot.SetHolding(null)
			. = TRUE
	if(.)
		_dropping.DropInto(loc)
		_dropping.Dropped(src)
		if(!_silent)
			_dropping.AnnounceInventoryChange(src, src)
		_dropping.TryCombineWithLoc()

/mob/physical/proc/CanUseAbility(sing/ability/_ability)
	return istype(_ability) // TODO

/mob/physical/SetHotbar(alist/_hotbar)
	for(var/key,elem in hotbar.__cells)
		var/obj/screen/button/hotbar_cell/cell = elem
		var/sing/ability/ability = RESOLVE_TO_SINGLETON(_hotbar[key])
		if((key in _hotbar) && CanUseAbility(ability))
			cell.SetAbility(ability)
		else
			cell.SetAbility(null)
