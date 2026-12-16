/obj/screen/button/close
	name = "Close"
	icon_state = "close"
	var/on_close_val = ON_CLOSE_GENERAL
	var/const/ON_CLOSE_GENERAL   = 1
	var/const/ON_CLOSE_INTERFACE = 2

/obj/screen/button/close/Initialise(atom/_loc, _mat, mob/_owner, obj/screen/_parent, _label, _width, _height)
	. = ..()
	SetSignal(SIGNAL_CLOSE, on_close_val)

/obj/screen/button/close/UpdateScreenBounds(_width, _height)
	if(istype(parent))
		pixel_x = ((parent.screen_width  - 2) * CELL_SIZE)

/obj/screen/button/close/interface
	on_close_val = ON_CLOSE_INTERFACE
