/obj/structure
	abstract_type = /obj/structure
	icon_state = "world"

/obj/structure/UpdateIcon(_update_overlays, _regenerate_overlays)
	. = ..()
	icon_state = initial(icon_state)
	if(length(inventory?.showing_to))
		icon_state = "[icon_state]_open"

/obj/structure/LeftClickedOn(mob/_clicker, list/_params)
	if(_clicker.client.dragging)
		return
	. = ..()
	if(inventory)
		_clicker.ShowInventory(inventory)

/datum/inventory/chest
	slots = 36

/obj/structure/chest
	name = "plain chest"
	inventory = /datum/inventory/chest
	icon = 'icons/structures/chest.dmi'
