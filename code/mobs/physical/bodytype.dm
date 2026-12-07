/mob/physical
	color = "#966d4c"
	var/sing/bodytype/bodytype = /sing/bodytype/androgyne
	
/mob/physical/GetBodytype()
	if(!istype(bodytype))
		SetBodytype(bodytype)
	return bodytype

/mob/physical/proc/SetBodytype(_bodytype, _skip_update = FALSE)
	var/sing/bodytype/new_bodytype = ispath(_bodytype) ? sys_singletons.GetSingleton(_bodytype) : _bodytype
	if(!istype(new_bodytype))
		new_bodytype = sys_singletons.GetSingleton(initial(bodytype) || /sing/bodytype/androgyne)
	if(bodytype != new_bodytype)
		bodytype = new_bodytype
		pixel_w = bodytype.offset_x
		pixel_z = bodytype.offset_y
		if(!_skip_update)
			UpdateIcon()
		return TRUE
	return FALSE
