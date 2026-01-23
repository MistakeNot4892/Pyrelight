/mob/creature
	var/sing/bodytype/bodytype = /sing/bodytype/androgyne

/mob/creature/proc/GetBodytype()
	if(!istype(bodytype))
		SetBodytype(bodytype)
	return bodytype

/mob/creature/proc/SetBodytype(_bodytype)
	var/sing/bodytype/new_bodytype = ispath(_bodytype) ? repo_singletons.GetSingleton(_bodytype) : _bodytype
	if(!istype(new_bodytype))
		new_bodytype = repo_singletons.GetSingleton(initial(bodytype) || /sing/bodytype/androgyne)
	if(bodytype != new_bodytype)
		bodytype = new_bodytype
		return TRUE
	return FALSE
