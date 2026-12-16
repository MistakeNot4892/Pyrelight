/obj/item
	abstract_type = /obj/item
	icon = 'icons/items/cube.dmi'
	icon_state = "world"
	maptext_x = 22
	maptext_y = -8
	var/immovable = FALSE

/obj/item/Initialise(atom/_loc, _mat, _amt)
	. = ..()

	if(!simulated)
		return

	var/update_icon = FALSE
	if(!isnull(_amt) && IsStackable())
		__amount = _amt
		update_icon = TRUE
	else if(__amount > 1)
		update_icon = TRUE

	if(!isturf(loc))
		UpdateVisFlags()
		if(ismob(loc))
			Collected(loc)
			update_icon = FALSE
	
	if(update_icon)
		UpdateIcon()

/obj/item/UpdateIcon(_update_overlays, _regenerate_overlays)
	. = ..()
	if(isturf(loc))
		icon_state = "world"
	else
		icon_state = "inventory"

	if(!IsStackable())
		return

	var/amt = GetAmount()
	if(icon_state == "inventory")
		maptext = STYLE_SMALLFONTS_OUTLINE(amt, 7, COLOR_WHITE, COLOR_BLACK)
	else
		maptext = null
	if(amt > 1)
		if(amt < GetMaxAmount() / 2)
			icon_state = "[icon_state]_x2"
		else
			icon_state = "[icon_state]_x3"

/obj/item/InteractedWith(mob/_user)
	_user.PickUp(src)
	return TRUE

/obj/item/CanBeCollected(mob/_collecting)
	return !immovable && ..()
	
/obj/item/debug
	name = "cube"

/obj/item/MouseDrag(over_object, src_location, over_location, src_control, over_control, params)
	. = ..()
	if(IsAdjacentTo(usr))
		usr?.client?.SetSelectedAtom(src, null, _dragging = TRUE)

/obj/item/MouseDrop(over_object, src_location, over_location, src_control, over_control, params)
	if(!(. = ..()))
		return
	if(immovable || !istype(over_object, /obj/abstract/inv_slot))
		return
	var/obj/abstract/inv_slot/inv_slot = over_object
	if(!inv_slot.GetHoldingAtom()?.IsAdjacentTo(src))
		return
	var/thing_loc = loc
	var/thing_appearance = appearance
	if(inv_slot.TryAcceptObject(usr, src, null))
		usr?.AnimatePickup(thing_loc, thing_appearance)

/obj/item/GetName(mob/_viewing, _skip_article = FALSE)
	if(!IsStackable())
		return ..()
	if(__amount == 1)
		if(_skip_article)
			return "[single_name]"
		return "\a [single_name]"
	return "\proper [__amount] [plural_name]"
