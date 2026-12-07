/obj/screen/inventory
	screen_loc = "10:0,10:0"
	var/obj/screen/header/inventory/header
	var/datum/inventory/showing_inv

/obj/screen/inventory/proc/ReturnToPool()
	if(!owner)
		DISPOSE(src)
		return
	showing_inv = null
	vis_contents.Cut() // header will be readded by ShowInventory()
	if(!istype(owner, /mob/physical))
		return
	var/mob/physical/creature = owner 
	LAZYDISTINCTADD(creature.inventory_screen_elems, src)

/obj/screen/inventory/Dispose()
	DISPOSE_NULL(header)
	vis_contents.Cut()
	return ..()

/obj/screen/inventory/proc/ShowInventory(datum/inventory/_show_inv)
	if(showing_inv == _show_inv)
		return FALSE
	// TODO: Update screen_loc?
	showing_inv = _show_inv
	vis_contents.Cut()
	if(!showing_inv)
		return
	var/inv_cells = length(showing_inv.master.inv_boxes)
	var/newWidth  = min(showing_inv.master.INV_COLUMNS, inv_cells) * showing_inv.master.INV_CELL_SIZE
	var/newHeight = ceil(inv_cells / showing_inv.master.INV_COLUMNS) * showing_inv.master.INV_CELL_SIZE
	UpdateScreenBounds(newWidth, newHeight)
	header.UpdateScreenBounds(newWidth, newHeight)
	vis_contents += showing_inv.master
	vis_contents += header

// Update elems, reset vis_contents()
/obj/screen/inventory/Initialise(atom/_loc, _mat, mob/_owner, obj/screen/_parent, _label, _width = 0, _height = 0)
	. = ..()
	header = new(_loc, _mat, _owner, src, "Inventory", _width, _height)
	vis_contents += header
