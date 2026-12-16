// Inventories are a bit fiddly, refer to code/datums/interface/inventory.dm
/datum/interface/inventory/mob

/mob
	inventory = /datum/interface/inventory/mob
	var/alist/showing_interfaces
	var/list/inventory_screen_elems

/mob/Move(NewLoc, Dir, step_x, step_y)
	if(!(. = ..()))
		return
	for(var/datum/interface/interface in showing_interfaces)
		if(!interface.IsAccessible(src))
			HideInterface(interface)

/mob/ForceMove(atom/_loc)
	if(!(. = ..()))
		return
	for(var/datum/interface/interface in showing_interfaces)
		if(!interface.IsAccessible(src))
			HideInterface(interface)

/mob/proc/ShowInterface(datum/interface/_int)
	var/obj/screen/interface/inv_elem = LAZYACCESS(showing_interfaces, _int)
	if(inv_elem)
		return FALSE
	if(!_int.IsAccessible(src))
		return FALSE
	// Take from pool or create a new one.
	if(length(inventory_screen_elems))
		inv_elem = pick(inventory_screen_elems)
		LAZYREMOVE(inventory_screen_elems, inv_elem)
	else
		inv_elem = new(null, null, src)
	inv_elem.header.UpdateMaptext(capitalise(_int.owner.GetName(src)))
	_int.AddShowing(src)
	LAZYINITALIST(showing_interfaces)
	showing_interfaces[_int] = inv_elem
	inv_elem.SetInterface(_int)
	LAZYDISTINCTADD(screen_elements, inv_elem)
	RefreshScreenElements()

/mob/proc/HideInterface(datum/interface/_int)
	var/obj/screen/interface/inv_elem = LAZYACCESS(showing_interfaces, _int)
	if(!inv_elem)
		return FALSE
	_int.RemoveShowing(src)
	LAZYREMOVE(showing_interfaces, _int)
	LAZYREMOVE(screen_elements, inv_elem)
	inv_elem.ReturnToPool()
	RefreshScreenElements()
