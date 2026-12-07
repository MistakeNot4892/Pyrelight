/obj/screen/button/sort
	name = "Sort"
	icon_state = "merge"

/obj/screen/button/sort/UpdateScreenBounds(_width, _height)
	if(istype(parent))
		pixel_x = ((parent.screen_width - 2) * CELL_SIZE) - 16

/obj/screen/button/sort/OnClick(params)
	var/obj/screen/inventory/inv = parent
	if(istype(inv))
		inv.showing_inv?.SortInventory()
