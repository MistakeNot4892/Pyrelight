/obj/item
	var/stack_type
	var/single_name
	var/plural_name
	VAR_PRIVATE/__max_amount = 10
	VAR_PRIVATE/__amount = 1

/obj/item/GetAmount()
	return __amount

/obj/item/GetMaxAmount()
	return __max_amount

/obj/item/IsStackable()
	return !isnull(stack_type)

/obj/item/CanStackWith(obj/item/_other)
	return IsStackable() && stack_type && istype(_other, stack_type) // && compare metadata

/obj/item/TryCombineWithLoc()
	if(DISPOSED(src) || GetAmount() <= 0 || !IsStackable() || throwing)
		return
	for(var/atom/movable/thing in loc)
		if(!thing.IsStackable() || thing.throwing)
			continue
		TryCombine(thing)
		if(DISPOSED(src) || GetAmount() <= 0)
			return

/obj/item/CombineWith(obj/item/_other)
	if(!IsStackable() || !_other.IsStackable())
		return
	if(_other.GetAmount() >= _other.GetMaxAmount())
		return FALSE
	var/taken = _other.AddAmount(__amount)
	RemoveAmount(taken)
	return TRUE

/obj/item/RemoveAmount(_amt)
	if(__amount < _amt)
		return FALSE
	__amount = max(0, __amount - _amt)
	if(__amount <= 0)
		DISPOSE(src)
	else
		UpdateIcon()
	return TRUE

/obj/item/AddAmount(_amt)
	var/max_taken = __max_amount - __amount
	if(max_taken <= 0)
		return 0
	if(_amt > max_taken)
		_amt = max_taken
	__amount += _amt
	UpdateIcon()
	return _amt

/obj/item/TransferTo(mob/_splitter, atom/_other, _amt)
	if(!IsStackable() || !_other.IsStackable() || _other.GetAmount() + _amt >= _other.GetMaxAmount() || GetAmount() <= _amt)
		return FALSE
	_other.AddAmount(_amt)
	RemoveAmount(_amt)
	return TRUE

/obj/item/TrySplit(mob/_splitter, _force_amt)
	if(!IsStackable() || GetAmount() <= 1)
		return
	var/start_amt = GetAmount()
	var/start_loc = loc
	var/amt = 1
	if(!isnull(_force_amt))
		amt = _force_amt
	else if(GetAmount() > 2)
		amt = input(_splitter, "How much would you like to remove from [GetName()]? Enter a number between 1 and [GetAmount()-1]", "Split Stack", round(__amount/2)) as num
		if(GetAmount() != start_amt ||  DISPOSED(src) || DISPOSED(_splitter) || loc != start_loc)
			return

	var/obj/item/new_stack = Split(loc, amt)
	if(ismob(new_stack.loc))
		new_stack.Collected()

	if(loc.inventory)
		var/obj/abstract/inv_slot/slot = loc.inventory.GetFreeInventorySlot()
		if(slot)
			slot.holding = new_stack
			new_stack.ForceMove(loc)
			slot.UpdateIcon()
			return slot

	return new_stack

/obj/item/Split(atom/_holder, _amt)
	if(!IsStackable())
		return
	if(isnull(_amt))
		_amt = round(__amount/2)
	if(_amt <= 0)
		return
	if(RemoveAmount(_amt))
		return new stack_type(_holder, null, _amt)

/obj/item/debug_stack
	name = "cubelet"
	single_name = "cubelet"
	plural_name = "cubelets"
	icon = 'icons/items/cubelet.dmi'
	stack_type = /obj/item/debug_stack
