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
