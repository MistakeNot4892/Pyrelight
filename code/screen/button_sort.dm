/obj/screen/button/sort
	name = "Sort"
	icon_state = "merge"

/obj/screen/button/sort/Initialise(atom/_loc, _mat, mob/_owner, obj/screen/_parent, _label, _width, _height)
	. = ..()
	SetSignal(SIGNAL_SORT, 1)

/obj/screen/button/sort/UpdateScreenBounds(_width, _height)
	if(istype(parent))
		pixel_x = ((parent.screen_width - 2) * CELL_SIZE) - 16
