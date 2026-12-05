/obj/screen/inventory_slot
	name = "inventory slot"
	icon = 'icons/screen/inventory.dmi'
	icon_state = "box"
	var/atom/movable/holding

/obj/screen/inventory_slot/LeftClickedOn(mob/_clicker, list/_params)
	if(holding)
		if(_params["shift"])
			holding.ExaminedBy(_clicker)
		else if(_params["ctrl"])
			owner.DropFromInventory(holding)

/obj/screen/inventory_slot/MiddleClickedOn(mob/_clicker, list/_params)
	if(holding)
		owner.DropFromInventory(holding)

/obj/screen/inventory_slot/proc/SetHolding(obj/item/_holding)
	if(holding == _holding)
		return FALSE
	holding = _holding
	UpdateIcon()

/obj/screen/inventory_slot/UpdateIcon(_update_overlays, _regenerate_overlays)
	. = ..()
	vis_contents.Cut()
	if(holding)
		vis_contents += holding

/obj/screen/inventory_slot/Dispose()
	if(holding)
		if(owner)
			owner.DropFromInventory(holding)
		else
			holding.ForceMove(null)
		holding = null
		vis_contents.Cut()
	return ..()

/obj/screen/inventory_slot/MouseDrop(over_object, src_location, over_location, src_control, over_control, params)
	. = ..()
	if(!holding)
		return
	if(istype(over_object, /obj/screen/inventory_slot))
		var/obj/screen/inventory_slot/inv = over_object
		if(inv.holding)
			return
		inv.holding = holding
		holding = null
		UpdateIcon()
		inv.UpdateIcon()	
		return

	if(istype(over_object, /obj/screen) || istype(over_object, /obj/abstract))
		return

	var/turf/target_turf = get_turf(over_object)
	if(!istype(target_turf))
		return

	var/atom/movable/dropped = holding
	if(owner.AdjacentTo(target_turf))
		owner.DropFromInventory(dropped)
		if(dropped.loc != target_turf)
			dropped.DelayedForceMove(target_turf, _delay = 1)
	else
		owner.DropFromInventory(dropped, _silent = TRUE)
		owner.ShowNearby(STYLE_NOTICE("\The [owner.GetName()] throws [dropped.GetName()]!"))
		dropped.ThrowAt(target_turf)

	owner.SetDir(get_dir(owner, target_turf))
