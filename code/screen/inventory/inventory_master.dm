/obj/abstract/inventory_master
	pixel_y = -16
	var/datum/interface/inventory/owner
	var/list/inv_boxes      = list()
	var/const/INV_CELL_SIZE = 32
	var/const/INV_COLUMNS   = 6

/obj/abstract/inventory_master/ExaminedBy(mob/_user)
	return

/obj/abstract/inventory_master/Initialise(atom/_loc, _mat, datum/interface/inventory/_owner, _total_slots)
	. = ..()
	owner = _owner
	var/rows = ceil(_total_slots / INV_COLUMNS)
	var/offset_x = 0
	var/offset_y = -16
	var/slots_to_make = _total_slots
	for(var/iy in 1 to rows)
		for(var/ix in 1 to INV_COLUMNS)
			var/obj/abstract/inv_slot/inv_slot = new(null, null, src)
			slots_to_make--
			inv_slot.pixel_x = offset_x
			inv_slot.pixel_y = offset_y
			inv_boxes += inv_slot
			if(slots_to_make <= 0)
				break
			offset_x += INV_CELL_SIZE
		if(slots_to_make <= 0)
			break
		offset_x = 0
		offset_y -= INV_CELL_SIZE
	vis_contents = inv_boxes

/obj/abstract/inventory_master/Dispose()
	if(owner)
		if(owner.master == src)
			owner.master = null
		owner = null
	DISPOSE_LIST(inv_boxes)
	vis_contents.Cut()
	return ..()
