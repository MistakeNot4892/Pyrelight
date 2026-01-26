/mob
	icon = 'icons/mobs/template.dmi'
	icon_state = "empty"
	pronouns = /sing/pronouns/plural
	var/list/screen_elements
	var/list/hidden_screen_elements

/mob/Login()
	. = ..()
	RefreshScreenElements()

/mob/proc/GetBodytype()
	return null

/mob/proc/RefreshScreenElements()
	if(client && length(screen_elements))
		client.screen = screen_elements

/mob/proc/HideScreenElement(obj/screen/_elem)
	LAZYREMOVE(screen_elements, _elem)
	client?.screen -= _elem
	LAZYDISTINCTADD(hidden_screen_elements, _elem)

/mob/proc/ShowScreenElement(obj/screen/_elem)
	LAZYREMOVE(hidden_screen_elements, _elem)
	client?.screen |= _elem
	LAZYDISTINCTADD(screen_elements, _elem)
