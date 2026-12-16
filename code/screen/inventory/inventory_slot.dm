/*
    Left-click:
        In the world, pick up an adjacent item.
        Without an item selected, on an occupied inventory slot: select the item.
        With an item selected, on an empty inventory slot: transfer the item to that inventory slot.
        With an item selected, on an occupied inventory slot: swap or combine with the other item.
        Holding shift: Quick swap an item into another open inventory.

    Right-click: 
        For non-stackable items, acts like left-click with the exception of quick swap.
        For stackable items in inventory, splits the stack in half and selects the new stack.
        Holding ctrl: Specify an amount instead of splitting by half.
        Holding shift: Do not select the new stack after splitting.

    Middle-click:
        On an occupied inventory slot: drops the item from the inventory.

    Click-drag:
        Onto an empty inventory slot, from an occupied inventory slot: pick up or transfer the item.
        Onto an occupied inventory slot, from an occupied inventory slot: swap or combine with the other item.
        Into the world from an occupied inventory slot: drop or throw the item.
*/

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

/obj/abstract/inv_slot/RightClickedOn(mob/_clicker, list/_params)

	to_world("augh 1")
	if(length(_clicker?.client?.__selected_slots))
		to_world("augh 2")
		_clicker.client.SetSelectedAtom(null, null)
		return

	if(_clicker.client?.__selected_atom)
		return ..()

	if(holding && holding.IsStackable() && holding.GetAmount() > 1)

		var/obj/abstract/inv_slot/new_stack
		if(_params["ctrl"])
			Lock(_clicker)
			new_stack = holding.TrySplit(_clicker)
			Unlock(_clicker)
		else
			new_stack = holding.TrySplit(_clicker, _force_amt = floor(holding.GetAmount() / 2))
		if(!_params["shift"] && istype(new_stack)) // Shift right-click just splits in place
			return new_stack.LeftClickedOn(_clicker, _params)

	if(!_params["shift"]) // Shift right-click just splits in place
		return LeftClickedOn(_clicker, _params)

/obj/abstract/inv_slot/LeftClickedOn(mob/_clicker, list/_params)

	SHOULD_CALL_PARENT(FALSE)

	if(locked || !_clicker.client)
		return TRUE

	var/quick_swap = !!_params["shift"]
	if(!holding)
		if(quick_swap || !_clicker.client.__selected_atom)
			return FALSE
		if(TryAcceptObject(_clicker, _clicker.client.__selected_atom, _clicker.client.__selected_slot))
			_clicker.client.SetSelectedAtom(null, null)
		return TRUE

	var/my_atom = GetHoldingAtom()
	if(quick_swap)
		for(var/datum/interface/inventory/interface in _clicker.showing_interfaces)
			if(interface.owner == my_atom)
				continue
			var/obj/abstract/inv_slot/swap_to = interface.GetFreeInventorySlot()
			if(!swap_to)
				continue
			swap_to.SwapWith(_clicker, src)
			return TRUE
		return FALSE
	
	if(_clicker.client.__selected_atom)
		if(TryAcceptObject(_clicker, _clicker.client.__selected_atom, _clicker.client.__selected_slot))
			_clicker.client.SetSelectedAtom(null, null)
	else
		_clicker.client.SetSelectedAtom(holding, src)
	return FALSE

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
	if(!usr.client)
		return FALSE

	. = ..()

	if(!holding && usr.client.__selected_atom?.IsStackable() && istype(over_object, /obj/abstract/inv_slot))
		if(!locked)
			LAZYDISTINCTADD(usr.client.__selected_slots, src)
			Lock(usr)
		var/obj/abstract/inv_slot/slot = over_object
		if(slot == src || slot.holding || slot.master != master)
			return
		if(istype(slot, /obj/abstract/inv_slot) && !slot.locked)
			LAZYADD(usr.client.__selected_slots, slot)
			slot.Lock(usr)
		return

	if(!locked && holding)
		usr.client.SetSelectedAtom(holding, src, _dragging = TRUE)

/obj/abstract/inv_slot/proc/TryAcceptObject(mob/_user, atom/movable/_thing, obj/abstract/inv_slot/_slot)

	if(locked)
		return FALSE

	// Typically dragging an item from the world into an inventory.
	if(!_slot)
		if(holding && _thing.IsStackable())
			if(_thing.TryCombine(holding))
				if(DISPOSED(_thing) || _thing.GetAmount() <= 0)
					DISPOSE(_thing)
					return TRUE
				return FALSE // We still have some amount of the original item left, so this is effectively a failure.
		else if(AddToInventory(_user, _thing, src))
			return TRUE
		return FALSE

	if(!holding)
		_slot.MoveHeldToSlot(_user, src)
		return TRUE

	if(_thing.TryCombine(holding))
		if(DISPOSED(_thing) || _thing.GetAmount() <= 0)
			_slot.SetHolding(null)
	else
		_slot.SwapWith(_user, src)
	return TRUE

/atom/proc/DistributeBetweenSlots(mob/_user, list/_splitting_to, obj/abstract/inv_slot/_slot)

	if(!IsStackable() || GetAmount() <= 1 || DISPOSED(src))
		return FALSE

	var/list/empty_valid_slots = list()
	for(var/obj/abstract/inv_slot/slot in _splitting_to)
		if(!slot.holding)
			slot.Unlock(_user)
			LAZYDISTINCTADD(empty_valid_slots, slot)

	if(!length(_splitting_to))
		return FALSE

	var/amount_to_split = GetAmount()
	var/amount_of_slots = length(empty_valid_slots)
	var/amount_per_slot = floor(amount_to_split / amount_of_slots)
	var/amount_bonus    = amount_to_split % amount_of_slots

	var/obj/abstract/inv_slot/first_slot = empty_valid_slots[1]
	first_slot.SetHolding(src)
	_slot.Unlock(_user)
	_slot.SetHolding(null)

	if(length(empty_valid_slots) <= 1)
		return TRUE

	if(amount_per_slot > 0)
		for(var/obj/abstract/inv_slot/slot in empty_valid_slots)
			if(slot == first_slot)
				continue
			var/atom/movable/new_stack = Split(loc, amount_per_slot)
			slot.SetHolding(new_stack)

	if(amount_bonus)
		for(var/obj/abstract/inv_slot/slot in empty_valid_slots)
			if(slot.holding)
				if(slot.holding != src && TransferTo(_user, slot.holding, 1))
					amount_bonus--
			else
				var/atom/movable/new_stack = Split(loc, 1)
				slot.SetHolding(new_stack)
				amount_bonus--
			if(amount_bonus <= 0 || GetAmount() <= 1)
				break
	return TRUE

/obj/abstract/inv_slot/MouseDrop(over_object, src_location, over_location, src_control, over_control, params)
	
	if(length(usr.client?.__selected_slots))
		if(usr.client.__selected_slot && usr.client.__selected_atom)
			usr.client.__selected_atom.DistributeBetweenSlots(usr, usr.client.__selected_slots, usr.client.__selected_slot)
		usr.client.SetSelectedAtom(null, null)
		return

	if(!holding)
		return

	if(!(. = ..()))
		return
	
	. = TRUE

	if(!holding)
		return

	if(locked)
		return

	if(istype(over_object, /obj/abstract/inv_slot))
		var/obj/abstract/inv_slot/inv_slot = over_object
		inv_slot.TryAcceptObject(usr, holding, src)
		return

	if(istype(over_object, /obj/screen) || istype(over_object, /obj/abstract))
		return

	if(istype(over_object, /obj/structure))
		var/obj/structure/struct = over_object
		struct.TryAcceptItemSlot(GetHoldingAtom(), src)
		return

	MoveHeldIntoWorld(GetHoldingAtom(), GET_TURF(over_object))

/obj/abstract/inv_slot/proc/MoveHeldIntoWorld(mob/_user, turf/_target)
	if(!holding || !istype(_user) || !istype(_target) || GetHoldingAtom() != _user)
		return FALSE
	var/atom/movable/dropped = holding
	if(_user.IsAdjacentTo(_target))
		_user.DropFromInventory(dropped)
		if(dropped.loc != _target)
			dropped.DelayedForceMove(_target, _delay = 1)
	else
		var/thing_name = dropped.GetName()
		dropped.throwing = TRUE // Prevent stack merges at loc.
		_user.DropFromInventory(dropped, _silent = TRUE)
		_user.ShowNearby(
			STYLE_NOTICE("You throw [thing_name]!"),
			STYLE_NOTICE("\The [_user.GetName()] throws [thing_name]!")
		)
		if(!DISPOSED(dropped))
			dropped.ThrowAt(_target)
	_user.SetDir(get_dir(_user, _target))
	return TRUE

/obj/abstract/inv_slot/proc/MoveHeldToSlot(mob/_user, obj/abstract/inv_slot/_other, _silent)
	if(_other.locked)
		return
	_other.holding = holding
	holding = null
	UpdateIcon()
	_other.UpdateIcon()	
	var/other_atom = _other.GetHoldingAtom()
	if(_other.holding && _other.holding.loc != other_atom)
		var/last_loc = _other.holding.loc
		_other.holding.ForceMove(other_atom)
		if(!_silent)
			_other.holding.AnnounceInventoryChange(_user, last_loc)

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
		return FALSE

	return TRUE

/obj/abstract/inv_slot/proc/SwapWith(mob/_user, obj/abstract/inv_slot/_other, _silent)

	if(locked || _other.locked)
		return

	var/other = _other.holding
	_other.holding = holding
	holding = other

	var/other_atom = _other.GetHoldingAtom()
	if(_other.holding && _other.holding.loc != other_atom)
		var/last_loc = _other.holding.loc
		_other.holding.ForceMove(other_atom)
		if(!_silent)
			_other.holding.AnnounceInventoryChange(_user, last_loc)
	_other.UpdateIcon()

	var/my_atom = GetHoldingAtom()
	if(holding && holding.loc != my_atom)
		var/last_loc = holding.loc
		holding.ForceMove(my_atom)
		if(!_silent)
			holding.AnnounceInventoryChange(_user, last_loc)
	UpdateIcon()

/obj/abstract/inv_slot/proc/GetHoldingAtom()
	return master?.owner?.owner
