/atom
	var/initialised = FALSE
	var/sing/pronouns/pronouns = /sing/pronouns/neuter

/atom/New()
	..()
	sys_atoms.Queue(src, args)

/atom/movable/proc/SetScreenLoc(_tx, _ty, _px, _py)
	//TODO: clamp to within map bounds.
	screen_loc = "[_tx]:[_px],[_ty]:[_py]"

/atom/proc/Initialise(atom/_loc, _mat)
	initialised = TRUE
	// Initialise material if supplied.
	if(ispath(_mat, /sing/material))
		SetMaterial(_mat)
	else if(ispath(material, /sing/material))
		SetMaterial(material)
	else if(!istype(material))
		SetMaterial(null)
	return INIT_GOOD

/atom/proc/LateInitialise()
	return INIT_GOOD

/atom/GetName(mob/viewing)
	return name

/atom/proc/GetPronouns()
	if(ispath(pronouns))
		SetPronouns(pronouns)
	return pronouns

/atom/proc/SetPronouns(_pronouns)
	var/sing/pronouns/new_pronouns = ispath(_pronouns) ? sys_singletons.GetSingleton(_pronouns) : _pronouns
	if(!istype(new_pronouns))
		new_pronouns = sys_singletons.GetSingleton(initial(pronouns) || /sing/pronouns/neuter)
	if(pronouns != new_pronouns)
		pronouns = new_pronouns
		return TRUE
	return FALSE

/atom/proc/TryMove(_dir, atom/_mover, _sprinting)
	return FALSE // Non-movables can't move!

/atom/proc/ClickedOn(list/_params)
	return

/atom/proc/ShowMessage(_msg, _msg_type = MESSAGE_VISIBLE)
	to_chat(src, _msg)

/atom/proc/ShowNearby(_msg, _msg_type = MESSAGE_VISIBLE)
	for(var/mob/viewer in viewers(world.view, get_turf(src)))
		viewer.ShowMessage(_msg, _msg_type)

/atom/proc/GetVisibleName()
	return name

/atom/proc/SetLayer(_layer)
	if(layer != _layer)
		layer = _layer
		return TRUE
	return FALSE

/atom/proc/SetDir(_dir)
	. = dir != _dir
	if(.)
		dir = _dir
