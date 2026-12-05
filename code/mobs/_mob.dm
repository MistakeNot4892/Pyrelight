/mob
	icon = 'icons/mobs/template.dmi'
	icon_state = "empty"
	pronouns = /sing/pronouns/plural

/mob/Login()
	. = ..()
	RefreshScreenElements()

/mob/proc/GetBodytype()
	return null

/mob/proc/OnWindowResize()
	return

/mob/proc/ShowStats(mob/show_to)
	to_chat(show_to, STYLE_WARNING("This mob doesn't have stats!"))

/mob/proc/PutInInventory(atom/movable/_collecting, _silent, obj/screen/inventory_slot/_slot)
	return FALSE

/mob/proc/DropFromInventory(atom/movable/_dropping, _silent)
	return FALSE

/mob/proc/TryToCollect(atom/movable/_thing, obj/screen/inventory_slot/_slot)
	if(!_thing.CanBeCollected(src))
		to_chat(src, STYLE_NOTICE("\The [_thing.GetName(_skip_article = TRUE)] won't budge!"))
	else if(!PutInInventory(_thing, _slot = _slot))
		to_chat(src, STYLE_WARNING("Your inventory is full!"))
	return TRUE
