/atom
	var/alist/current_overlays
	var/alist/current_underlays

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

/atom/proc/SetOverlays(alist/_overlays, _skip_update = FALSE)
	current_overlays = _overlays
	if(!_skip_update)
		UpdateOverlays(_regenerate = TRUE)

/atom/proc/SetOverlay(_overlay_layer, _overlay, _skip_update = FALSE)
	if(_overlay)
		if(!islist(_overlay))
			_overlay = list(_overlay)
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

/atom/proc/SetIcon(_icon)
	if(icon != _icon)
		icon = _icon
		return TRUE
	return FALSE

/atom/proc/SetIconState(_icon_state)
	if(icon_state != _icon_state)
		icon_state = _icon_state
		return TRUE
	return FALSE
