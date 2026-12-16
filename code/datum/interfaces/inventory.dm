// Inventory pattern:
//   - Atoms have var/datum/interface/inventory/inventory, if set to a path will initialize in New()
//   - Inventory datum has a master inventory object which creates (and adds to vis contents) a set of inventory slots.
//   - When a mob views an inventory, a screen element is pulled from a pool on that mob, or created, holding only a header bar (for dragging/closing).
//   - The screen element is then pointed at the /datum/interface/inventory, which adds the contents of the inv master to the screen elements vis_contents for interaction.
//   - When a mob ceases to view an inventory, the screen element is clearned and returned to the pool.

/datum/interface/inventory
	sortable = TRUE
	var/slots = 18
	var/obj/abstract/inventory_master/master

/datum/interface/inventory/New(atom/_owner)
	master = new(null, null, src, slots)
	..()

/datum/interface/inventory/Dispose()
	DISPOSE(master)
	return ..()

/datum/interface/inventory/GetInterfaceWidth()
	return min(master.INV_COLUMNS, length(master.inv_boxes)) * master.INV_CELL_SIZE

/datum/interface/inventory/GetInterfaceHeight()
	return ceil(length(master.inv_boxes) / master.INV_COLUMNS) * master.INV_CELL_SIZE

/datum/interface/inventory/GetVisibleElements()
	return master

/datum/interface/inventory/proc/GetFreeInventorySlot()
	for(var/obj/abstract/inv_slot/slot in master.inv_boxes)
		if(!slot.holding)
			return slot
	return null

/datum/interface/inventory/SortInterface()

	for(var/obj/abstract/inv_slot/slot in master.inv_boxes)
		if(slot.locked)
			return // No sorting while the inventory is locked.

	// Collect list and clear inventory.
	var/list/all_my_stuff = list()
	for(var/obj/abstract/inv_slot/slot in master.inv_boxes)
		if(slot.holding)
			all_my_stuff += slot.holding
			slot.holding = null
			slot.UpdateIcon()

	// Merge stacks.
	for(var/atom/movable/thing in all_my_stuff)
		if(!thing.IsStackable())
			continue
		for(var/atom/movable/other_thing in all_my_stuff)
			if(other_thing != thing && thing.TryCombine(other_thing) && (DISPOSED(thing) || thing.GetAmount() <= 0))
				all_my_stuff -= thing
				break

	// Sort the list by name and amount.
	all_my_stuff = sort_list(all_my_stuff, /proc/cmp_movable_asc)

	// Write list back into inventory.
	for(var/obj/abstract/inv_slot/slot in master.inv_boxes)
		if(!length(all_my_stuff))
			break
		var/thing = all_my_stuff[1]
		all_my_stuff -= thing
		slot.holding = thing
		slot.UpdateIcon()
