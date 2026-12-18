/mob
	icon = 'icons/mobs/template.dmi'
	icon_state = "empty"
	pronouns = /sing/pronouns/plural
	var/datum/interface/skill_list/skill_list

/mob/Initialise(atom/_loc, _mat)
	. = ..()
	if(ispath(skill_list))
		skill_list = new skill_list(src)

/mob/Login()
	. = ..()
	RefreshScreenElements()

/mob/proc/GetBodytype()
	return null

/mob/proc/OnWindowResize()
	return

/mob/proc/ShowStats(mob/show_to)
	to_chat(show_to, STYLE_WARNING("This mob doesn't have stats!"))

/mob/proc/PutInInventory(atom/movable/_collecting, _silent, obj/abstract/inv_slot/_slot)
	return FALSE

/mob/proc/DropFromInventory(atom/movable/_dropping, _silent)
	return FALSE

/mob/proc/PickUp(atom/movable/_thing)
	var/atom/thing_loc   = _thing.loc
	var/thing_appearance = _thing.appearance
	if(!_thing.CanBeCollected(src))
		to_chat(src, STYLE_NOTICE("\The [_thing.GetName(_skip_article = TRUE)] won't budge!"))
		return FALSE
	if(!PutInInventory(_thing))
		return FALSE
	if(isturf(thing_loc))
		AnimatePickup(thing_loc, thing_appearance)
	return TRUE

#define FADE_TIME 3
/mob/proc/AnimatePickup(atom/_thing_loc, _thing_appearance)
	if(_thing_loc == loc)
		return FALSE
	var/obj/abstract/effect/dummy = new(_thing_loc)
	dummy.appearance = _thing_appearance
	animate(dummy, alpha = 0, time = FADE_TIME)
	ADD_TIMER(CALLBACK(dummy, TYPE_PROC_REF(/atom/movable, StepDir), get_dir(dummy, src)), 0)
	ADD_TIMER(CALLBACK(dummy, TYPE_PROC_REF(/datum, DisposeSelf)), FADE_TIME + 2)
	return TRUE
#undef FADE_TIME

/mob/proc/SetHotbar(alist/_hotbar)
	return
