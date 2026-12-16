/obj/structure
	abstract_type = /obj/structure
	icon_state = "world"

/obj/structure/UpdateIcon(_update_overlays, _regenerate_overlays)
	. = ..()
	icon_state = initial(icon_state)
	if(length(inventory?.showing_to))
		icon_state = "[icon_state]_open"

/obj/structure/InteractedWith(mob/_clicker, list/_params)
	if((. = ..()))
		return
	if(inventory)
		_clicker.ShowInterface(inventory)
		return TRUE
	return FALSE

/obj/structure/TryAcceptItemSlot(mob/_user, obj/abstract/inv_slot/_slot)
	if(inventory && _slot)
		if(inventory == _slot.master.owner || !_user.IsAdjacentTo(src))
			return FALSE
		var/obj/abstract/inv_slot/swap_to = inventory.GetFreeInventorySlot()
		swap_to?.SwapWith(_user, _slot)
		return TRUE
	return ..()

/datum/interface/inventory/chest
	slots = 36

/obj/structure/chest
	name = "plain chest"
	inventory = /datum/interface/inventory/chest
	icon = 'icons/structures/chest.dmi'
