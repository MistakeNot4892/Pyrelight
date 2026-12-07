/obj/screen/button/close
	name = "Close"
	icon_state = "close"

/obj/screen/button/close/OnClick(params)
	owner?.HideScreenElement(parent)

/obj/screen/button/close/UpdateScreenBounds(_width, _height)
	if(istype(parent))
		pixel_x = ((parent.screen_width  - 2) * CELL_SIZE)

/obj/screen/button/close/inventory/OnClick(params)
	if(!istype(owner, /mob/physical) || !istype(parent, /obj/screen/inventory))
		return
	var/mob/physical/creature = owner
	var/obj/screen/inventory/inv_elem = parent
	if(inv_elem.showing_inv)
		creature.HideInventory(inv_elem.showing_inv)
