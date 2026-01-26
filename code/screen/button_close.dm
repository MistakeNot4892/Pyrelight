/obj/screen/button/close
	name = "Close"
	icon_state = "close"

/obj/screen/button/close/Click(location, control, params)
	. = ..()
	owner?.HideScreenElement(parent)

/obj/screen/button/close/UpdateScreenBounds(_width, _height)
	if(istype(parent))
		pixel_x = ((parent.screen_width  - 2) * CELL_SIZE)
		pixel_y = ((parent.screen_height - 2) * CELL_SIZE)
