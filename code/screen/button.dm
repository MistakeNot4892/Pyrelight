/obj/screen/button
	icon = 'icons/screen/buttons.dmi'
	maptext_y = -4
	maptext_x = 0
	maptext_width  = 32
	maptext_height = 16
	var/icon_idle
	var/icon_over
	var/icon_down

/obj/screen/button/Initialise(atom/_loc, _mat, mob/_owner, obj/screen/_parent, _label, _width = 0, _height = 0)
	icon_idle = icon_state
	icon_over = "[icon_state]_over"
	icon_down = "[icon_state]_down"
	. = ..()

/obj/screen/button/SetUIData(_id, _function)
	return

/obj/screen/button/MouseEntered(location, control, params)
	. = ..()
	icon_state = icon_over

/obj/screen/button/MouseExited(location, control, params)
	. = ..()
	icon_state = icon_idle

/obj/screen/button/MouseDown(location, control, params)
	. = ..()
	icon_state = icon_down

/obj/screen/button/ClientMouseUp(location, control, params)
	. = ..()
	icon_state = icon_idle
