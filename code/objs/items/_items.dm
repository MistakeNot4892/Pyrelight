/obj/item
	abstract_type = /obj/item
	icon = 'icons/items/cube.dmi'
	icon_state = "world"

/obj/item/UpdateIcon(_update_overlays, _regenerate_overlays)
	. = ..()
	if(isturf(loc))
		icon_state = "world"
	else
		icon_state = "inventory"

/obj/item/InteractedWith(mob/_user)
	to_chat(_user, STYLE_NOTICE("You fiddle with \the [src]."))
	return TRUE

/obj/item/mysterious_cube
	name = "mysterious cube"
