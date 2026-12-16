/obj/screen/button/hotbar_cell
	name = "hotbar"
	icon = 'icons/screen/hotbar.dmi'
	icon_state = "box"
	maptext_y = -4
	maptext_x = 0
	maptext_width  = 32
	maptext_height = 16

/obj/screen/button/hotbar_cell/Initialise(atom/_loc, _mat, mob/_owner, obj/screen/_parent, _label, _width, _height, _hotbar_index)
	. = ..()
	SetSignal(SIGNAL_HOTBAR, _hotbar_index)