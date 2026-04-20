/datum/input_handler
	var/client/owner

/datum/input_handler/New(client/_client)
	..()
	if(istype(_client))
		owner = _client

/datum/input_handler/proc/OnClick(_object, _location, _control, _params)
	if(!owner?.mob)
		return
	var/modifiers = params2list(_params)
	if(modifiers["middle"])
		owner.mob.MiddleClickOn(_object, modifiers["ctrl"], modifiers["alt"])
	else if(modifiers["left"])
		owner.mob.LeftClickOn(_object, modifiers["ctrl"], modifiers["alt"])
	else if(modifiers["right"])
		owner.mob.RightClickOn(_object, modifiers["ctrl"], modifiers["alt"])
