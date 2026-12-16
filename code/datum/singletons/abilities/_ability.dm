/sing/ability
	abstract_type = /sing/ability
	var/name
	var/desc
	var/icon = 'icons/screen/hotbar_icons.dmi'
	var/icon_state
	var/image/hotbar_image

/sing/ability/Initialise()
	. = ..()
	hotbar_image = image(icon, icon_state)
	hotbar_image.appearance_flags |= (RESET_COLOR | RESET_ALPHA)

/sing/ability/proc/InvokeAbility(mob/_invoker)
	_invoker.ShowNearby("You use [name]!", "[_invoker.GetName()] uses [name]!")
