/datum/interface
	var/atom/owner
	var/list/showing_to
	var/draggable = TRUE
	var/closable = TRUE
	var/sortable = FALSE

/datum/interface/New(atom/_owner)
	owner = _owner
	..()

/datum/interface/proc/GetInterfaceTitle()
	return capitalise(owner?.GetName(_skip_article = TRUE))

/datum/interface/proc/IsAccessible(mob/_viewer)
	return owner == _viewer || _viewer.IsAdjacentTo(owner)

/datum/interface/Dispose()
	if(owner)
		if(owner.inventory == src)
			owner.inventory = null
		owner = null
	for(var/mob/physical/viewer in showing_to)
		viewer.HideInterface(src)
	return ..()

/datum/interface/proc/GetVisibleElements()
	return

/datum/interface/proc/AddShowing(mob/_viewing)
	if(_viewing in showing_to)
		return FALSE
	LAZYADD(showing_to, _viewing)
	if(length(showing_to) == 1) // First time opening.
		owner.UpdateIcon()
	return TRUE

/datum/interface/proc/RemoveShowing(mob/_viewing)
	if(!length(showing_to) || !(_viewing in showing_to))
		return FALSE
	LAZYREMOVE(showing_to, _viewing)
	if(!length(showing_to))
		owner.UpdateIcon()
	return TRUE

/datum/interface/proc/GetInterfaceWidth()
	return 0

/datum/interface/proc/GetInterfaceHeight()
	return 0

/datum/interface/proc/SortInterface()
	return
