// Inventories are a bit fiddly, refer to code/screen/inventory/_inventory.dm
/datum/inventory/mob

/mob
	inventory = /datum/inventory/mob
	var/alist/showing_inventories
	var/list/inventory_screen_elems

/mob/Move(NewLoc, Dir, step_x, step_y)
	if(!(. = ..()))
		return
	for(var/datum/inventory/inv in showing_inventories)
		if(!inv.IsAccessible(src))
			HideInventory(inv)

/mob/ForceMove(atom/_loc)
	if(!(. = ..()))
		return
	for(var/datum/inventory/inv in showing_inventories)
		if(!inv.IsAccessible(src))
			HideInventory(inv)

/mob/proc/ShowInventory(datum/inventory/_inv)
	var/obj/screen/inventory/inv_elem = LAZYACCESS(showing_inventories, _inv)
	if(inv_elem)
		return FALSE
	if(!_inv.IsAccessible(src))
		return FALSE
	// Take from pool or create a new one.
	if(length(inventory_screen_elems))
		inv_elem = pick(inventory_screen_elems)
		LAZYREMOVE(inventory_screen_elems, inv_elem)
	else
		inv_elem = new(null, null, src)
	inv_elem.header.UpdateMaptext(capitalise(_inv.owner.GetName(src)))
	_inv.AddShowing(src)
	LAZYINITALIST(showing_inventories)
	showing_inventories[_inv] = inv_elem
	inv_elem.ShowInventory(_inv)
	LAZYDISTINCTADD(screen_elements, inv_elem)
	RefreshScreenElements()

/mob/proc/HideInventory(datum/inventory/_inv)
	var/obj/screen/inventory/inv_elem = LAZYACCESS(showing_inventories, _inv)
	if(!inv_elem)
		return FALSE
	_inv.RemoveShowing(src)
	LAZYREMOVE(showing_inventories, _inv)
	LAZYREMOVE(screen_elements, inv_elem)
	inv_elem.ReturnToPool()
	RefreshScreenElements()
