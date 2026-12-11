/obj/abstract/inv_slot
	name = "inventory slot"
	icon = 'icons/screen/inventory.dmi'
	icon_state = "box"

	var/locked = FALSE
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

/obj/abstract/inv_slot/proc/TryRemoveFromInv(mob/_user)
	if(!holding || locked)
		return FALSE
	var/mob/owner = GetHoldingAtom()
	if(istype(owner) && owner == _user)
		owner.DropFromInventory(holding)
		return TRUE
	return FALSE

/obj/abstract/inv_slot/LeftClickedOn(mob/_clicker, list/_params)

	if(!holding || locked)
		return

	if(_clicker.client.dragging)
		return

	var/my_atom = GetHoldingAtom()
	if(_params["ctrl"] && holding.IsStackable())
		Lock(_clicker)
		holding.TrySplit(_clicker)
		Unlock(_clicker)
	else if(_params["shift"])
		for(var/inv_datum in _clicker.showing_inventories)
			var/datum/inventory/inv = inv_datum
			if(inv.owner != my_atom)
				var/obj/abstract/inv_slot/swap_to = inv.GetFreeInventorySlot()
				if(swap_to)
					swap_to.SwapWith(src)
					break

/obj/abstract/inv_slot/MiddleClickedOn(mob/_clicker, list/_params)
	TryRemoveFromInv(_clicker)

/obj/abstract/inv_slot/proc/SetHolding(obj/item/_holding)
	if(locked || holding == _holding)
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

/obj/abstract/inv_slot/proc/Unlock(mob/_locker)
	if(!locked)
		return
	locked = FALSE
	SetOverlay(1, null)

/obj/abstract/inv_slot/proc/Lock(mob/_locker)
	if(locked)
		return
	locked = TRUE
	var/image/fade = image(icon, "box_fade")
	fade.layer = layer + 0.1
	SetOverlay(1, fade)

/obj/abstract/inv_slot/MouseDrag(over_object, src_location, over_location, src_control, over_control, params)
	if(locked)
		return FALSE
	. = ..()
	if(holding)
		usr?.client?.SetMouseDragging(holding, src)

/obj/abstract/inv_slot/proc/TryAcceptObject(mob/_user, atom/movable/_thing, obj/abstract/inv_slot/_slot)
	if(locked)
		return FALSE

	// Typically dragging an item from the world into an inventory.
	if(!_slot)
		if(holding && IsStackable())
			if(_thing.TryCombine(holding) && (DISPOSED(_thing) || _thing.GetAmount() <= 0))
				DISPOSE(_thing)
				return TRUE
		else if(AddToInventory(_user, _thing, src))
			return TRUE
		return FALSE

	if(holding)
		if(_thing.TryCombine(holding))
			if(DISPOSED(_thing) || _thing.GetAmount() <= 0)
				_slot.SetHolding(null)
		else
			_slot.SwapWith(src)
	else
		_slot.MoveHeldToSlot(src)

/obj/abstract/inv_slot/MouseDrop(over_object, src_location, over_location, src_control, over_control, params)
	. = ..()
	
	usr?.client?.SetMouseDragging(null, null)
	if(!holding || locked)
		return

	if(istype(over_object, /obj/abstract/inv_slot))
		var/obj/abstract/inv_slot/inv = over_object
		inv.TryAcceptObject(usr, holding, src)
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
	if(owner.IsAdjacentTo(target_turf))
		owner.DropFromInventory(dropped)
		if(dropped.loc != target_turf)
			dropped.DelayedForceMove(target_turf, _delay = 1)
	else
		var/thing_name = dropped.GetName()
		dropped.throwing = TRUE // Prevent stack merges at loc.
		owner.DropFromInventory(dropped, _silent = TRUE)
		owner.ShowNearby(STYLE_NOTICE("\The [owner.GetName()] throws [thing_name]!"))
		if(!DISPOSED(dropped))
			dropped.ThrowAt(target_turf)

	owner.SetDir(get_dir(owner, target_turf))

/obj/abstract/inv_slot/proc/MoveHeldToSlot(obj/abstract/inv_slot/_other)
	if(locked || _other.locked)
		return
	_other.holding = holding
	holding = null
	UpdateIcon()
	_other.UpdateIcon()	
	var/other_atom = _other.GetHoldingAtom()
	if(_other.holding && _other.holding.loc != other_atom)
		_other.holding.ForceMove(other_atom)

/obj/abstract/inv_slot/proc/AddToInventory(mob/_collecting, atom/movable/_thing)

	if(locked)
		return FALSE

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

/obj/abstract/inv_slot/proc/SwapWith(obj/abstract/inv_slot/_other)

	if(locked || _other.locked)
		return

	var/other = _other.holding
	_other.holding = holding
	holding = other

	var/my_atom = GetHoldingAtom()
	if(holding && holding.loc != my_atom)
		holding.ForceMove(my_atom)
	UpdateIcon()

	var/other_atom = _other.GetHoldingAtom()
	if(_other.holding && _other.holding.loc != other_atom)
		_other.holding.ForceMove(other_atom)
	_other.UpdateIcon()

/obj/abstract/inv_slot/proc/GetHoldingAtom()
	return master?.owner?.owner
