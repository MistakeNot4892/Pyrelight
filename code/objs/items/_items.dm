/obj/item
	abstract_type = /obj/item
	icon = 'icons/items/cube.dmi'
	icon_state = "world"
	var/immovable = FALSE
	var/stackable = FALSE

/obj/item/IsStackable()
	return stackable

/obj/item/UpdateIcon(_update_overlays, _regenerate_overlays)
	. = ..()
	if(isturf(loc))
		icon_state = "world"
	else
		icon_state = "inventory"

/obj/item/InteractedWith(mob/_user)
	_user.TryToCollect(src)
	return TRUE

/obj/item/CanBeCollected(mob/_collecting)
	return !immovable && ..()
	
/obj/item/debug
	name = "mysterious cube"

/obj/item/MouseDrop(over_object, src_location, over_location, src_control, over_control, params)
	. = ..()
	if(immovable || !istype(over_object, /obj/screen/inventory_slot))
		return
	var/obj/screen/inventory_slot/inv = over_object
	if(inv.holding || !inv.owner.AdjacentTo(src))
		return
	inv.owner.TryToCollect(src, inv)
