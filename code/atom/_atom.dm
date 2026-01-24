/atom
	var/initialised = FALSE
	var/sing/pronouns/pronouns = /sing/pronouns/neuter
	var/alist/current_overlays

/atom/New()
	..()
	repo_atoms.Queue(src, args)

/atom/proc/Initialise()
	initialised = TRUE
	return INIT_GOOD

/atom/proc/UpdateOverlays(_regenerate = FALSE)
	return

/atom/proc/GetPronouns()
	if(ispath(pronouns))
		SetPronouns(pronouns)
	return pronouns

/atom/proc/SetPronouns(_pronouns)
	var/sing/pronouns/new_pronouns = ispath(_pronouns) ? repo_singletons.GetSingleton(_pronouns) : _pronouns
	if(!istype(new_pronouns))
		new_pronouns = repo_singletons.GetSingleton(initial(pronouns) || /sing/pronouns/neuter)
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
		LAZYREMOVEALIST(current_overlays, _overlay_layer)
	if(!_skip_update)
		UpdateOverlays(_regenerate = TRUE)

/atom/proc/UpdateIcon(_update_overlays = TRUE)
	if(_update_overlays)
		UpdateOverlays()

/atom/proc/RegenerateOverlays()
	return

/atom/UpdateOverlays(_regenerate = FALSE)
	if(_regenerate)
		RegenerateOverlays()
	var/list/apply_overlays = list()
	for(var/overlay_key,overlay_value in current_overlays)
		for(var/image/overlay_image as anything in overlay_value)
			apply_overlays |= overlay_image
	overlays = apply_overlays
