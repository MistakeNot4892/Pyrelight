/obj/abstract/inv_slot
	name = "inventory slot"
	icon = 'icons/screen/inventory.dmi'
	icon_state = "box"

	var/obj/abstract/inventory_master/master
	var/atom/movable/holding

/obj/abstract/inv_slot/Initialise(atom/_loc, _mat, obj/abstract/inventory_master/_master)
	. = ..()
	master = _master

/obj/abstract/inv_slot/Dispose()
	if(holding)
		var/atom/movable/thing     = holding
		var/atom/movable/thing_loc = holding.loc
		SetHolding(null)
		thing.DropInto(thing_loc.loc)
		if(ismob(thing_loc))
			thing.Dropped(thing_loc)
	if(master)
		master = null
		LAZYREMOVE(master.inv_boxes, src)
	return ..()

/obj/abstract/inv_slot/proc/GetHoldingAtom()
	return master?.owner?.owner

/obj/abstract/inv_slot/proc/TryRemoveFromInv(mob/_user)
	if(!holding)
		return FALSE
	var/mob/owner = GetHoldingAtom()
	to_chat(_user, "owner is [owner]")
	if(istype(owner) && owner == _user)
		to_chat(_user, "hi 3")
		owner.DropFromInventory(holding)
		return TRUE
	return FALSE

/obj/abstract/inv_slot/LeftClickedOn(mob/_clicker, list/_params)
	if(holding && _params["ctrl"] && holding.IsStackable())
		holding.TrySplit(_clicker)

/obj/abstract/inv_slot/MiddleClickedOn(mob/_clicker, list/_params)
	TryRemoveFromInv(_clicker)

/obj/abstract/inv_slot/proc/SetHolding(obj/item/_holding)
	if(holding == _holding)
		return FALSE
	holding = _holding
	UpdateIcon()

/obj/abstract/inv_slot/ExaminedBy(mob/_user)
	return holding?.ExaminedBy(_user)

/obj/abstract/inv_slot/UpdateIcon(_update_overlays, _regenerate_overlays)
	. = ..()
	vis_contents.Cut()
	if(holding)
		vis_contents += holding

/obj/abstract/inv_slot/MouseDrag(over_object, src_location, over_location, src_control, over_control, params)
	. = ..()
	if(holding)
		usr?.client?.SetMouseDragging(holding)

/obj/abstract/inv_slot/MouseDrop(over_object, src_location, over_location, src_control, over_control, params)
	. = ..()
	
	usr?.client?.SetMouseDragging(null)
	if(!holding)
		return

	if(istype(over_object, /obj/abstract/inv_slot))
		var/obj/abstract/inv_slot/inv = over_object
		if(inv.holding)
			if(holding.TryCombine(inv.holding))
				if(DISPOSED(holding) || holding.GetAmount() <= 0)
					SetHolding(null)
			else
				var/other = inv.holding
				inv.holding = holding
				holding = other
				inv.UpdateIcon()
				UpdateIcon()
		else
			inv.holding = holding
			holding = null
			UpdateIcon()
			inv.UpdateIcon()	
		return

	if(istype(over_object, /obj/screen) || istype(over_object, /obj/abstract))
		return

	var/turf/target_turf = GET_TURF(over_object)
	if(!istype(target_turf))
		return

	var/mob/owner = GetHoldingAtom()
	if(!istype(owner) || owner != usr)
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

/obj/abstract/inv_slot/proc/AddToInventory(mob/_collecting, atom/movable/_thing)
	if(!_thing.CanBeCollected(_collecting))
		to_chat(_collecting, STYLE_NOTICE("\The [_thing.GetName(_skip_article = TRUE)] won't budge!"))
		return FALSE

	// TODO: handle dragging stuff into an inventory that isn't yours.
	var/mob/owner = GetHoldingAtom()
	if(!istype(owner) || owner != _collecting)
		return FALSE

	if(!_collecting.PutInInventory(_thing, _slot = src))
		to_chat(_collecting, STYLE_WARNING("Your inventory is full!"))
		return FALSE

	return TRUE
