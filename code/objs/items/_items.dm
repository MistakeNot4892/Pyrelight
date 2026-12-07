/obj/item
	abstract_type = /obj/item
	icon = 'icons/items/cube.dmi'
	icon_state = "world"
	maptext_x = 22
	maptext_y = -8
	var/immovable = FALSE

/obj/item/Initialise(atom/_loc, _mat, _amt)
	. = ..()
	if(!isnull(_amt) && IsStackable())
		amount = _amt
		UpdateIcon()

/obj/item/UpdateIcon(_update_overlays, _regenerate_overlays)
	. = ..()
	if(isturf(loc))
		icon_state = "world"
	else
		icon_state = "inventory"

	if(!IsStackable())
		return

	if(icon_state == "inventory")
		maptext = STYLE_SMALLFONTS_OUTLINE(amount, 7, COLOR_WHITE, COLOR_BLACK)
	else
		maptext = null
	if(amount > 1)
		if(amount < max_amount / 2)
			icon_state = "[icon_state]_x2"
		else
			icon_state = "[icon_state]_x3"

/obj/item/InteractedWith(mob/_user)
	_user.PickUp(src)
	return TRUE

/obj/item/CanBeCollected(mob/_collecting)
	return !immovable && ..()
	
/obj/item/debug
	name = "mysterious cube"

/obj/item/MouseDrag(over_object, src_location, over_location, src_control, over_control, params)
	. = ..()
	usr?.client?.SetMouseDragging(src)

/obj/item/MouseDrop(over_object, src_location, over_location, src_control, over_control, params)
	. = ..()
	if(immovable || !istype(over_object, /obj/abstract/inv_slot))
		return
	var/obj/abstract/inv_slot/inv = over_object
	if(inv.holding || !inv.GetHoldingAtom()?.IsAdjacentTo(src))
		return
	inv.AddToInventory(usr, src, inv)

/obj/item/GetName(mob/_viewing, _skip_article = FALSE)
	if(!IsStackable())
		return ..()
	if(amount == 1)
		if(_skip_article)
			return "[single_name]"
		return "\a [single_name]"
	return "\proper [amount] [plural_name]"
