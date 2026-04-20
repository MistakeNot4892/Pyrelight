/atom
	var/initialised = FALSE
	var/sing/pronouns/pronouns = /sing/pronouns/neuter
	var/alist/current_overlays
	var/alist/current_underlays

/atom/New()
	..()
	sys_atoms.Queue(src, args)

/atom/movable/proc/SetScreenLoc(_tx, _ty, _px, _py)
	//TODO: clamp to within map bounds.
	screen_loc = "[_tx]:[_px],[_ty]:[_py]"

/atom/proc/Initialise(atom/_loc)
	initialised = TRUE
	return INIT_GOOD

/atom/proc/UpdateOverlays(_regenerate = FALSE)
	if(_regenerate)
		RegenerateOverlays()
	var/list/apply_overlays = list()
	for(var/overlay_key,overlay_value in current_overlays)
		for(var/image/overlay_image as anything in overlay_value)
			apply_overlays |= overlay_image
	overlays = apply_overlays

	var/list/apply_underlays = list()
	for(var/underlay_key,underlay_value in current_underlays)
		for(var/image/underlay_image as anything in underlay_value)
			apply_underlays |= underlay_image
	underlays = apply_underlays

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

/atom/proc/SetOverlays(alist/_overlays, _skip_update = FALSE)
	current_overlays = _overlays
	if(!_skip_update)
		UpdateOverlays(_regenerate = TRUE)

/atom/proc/SetOverlay(_overlay_layer, _overlay, _skip_update = FALSE)
	if(_overlay)
		LAZYSETALIST(current_overlays, _overlay_layer, _overlay)
	else
		LAZYREMOVE(current_overlays, _overlay_layer)
	if(!_skip_update)
		UpdateOverlays(_regenerate = TRUE)

/atom/proc/UpdateIcon(_update_overlays = TRUE, _regenerate_overlays = FALSE)
	if(_update_overlays || _regenerate_overlays)
		UpdateOverlays(_regenerate_overlays)

/atom/proc/RegenerateOverlays()
	return

/atom/proc/TryMove(_dir, atom/_mover)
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
