/obj/screen/button/toggle_inventory
	icon = 'icons/screen/inventory.dmi'
	icon_state = "inv"

/obj/screen/button/toggle_inventory/Initialise(atom/_loc, _mat, mob/_owner, obj/screen/_parent, _label, _width, _height)
	. = ..()
	SetSignal(SIGNAL_TOGGLE_INTERFACE, INTERFACE_INVENTORY)

/obj/screen/button/show_skills
	icon = 'icons/screen/inventory.dmi'
	icon_state = "skills"

/obj/screen/button/show_skills/Initialise(atom/_loc, _mat, mob/_owner, obj/screen/_parent, _label, _width, _height)
	. = ..()
	SetSignal(SIGNAL_TOGGLE_INTERFACE, INTERFACE_SKILLS)
