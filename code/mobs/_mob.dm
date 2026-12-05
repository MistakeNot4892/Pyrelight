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
