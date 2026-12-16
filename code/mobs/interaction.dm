/mob/proc/LeftClickOn(var/atom/_thing, list/_params)
	_thing?.LeftClickedOn(src, _params)

/mob/proc/RightClickOn(atom/_thing, list/_params)
	to_world("augh 3")
	if(client?.__selected_atom || length(client?.__selected_slots))
		client.SetSelectedAtom(null, null)
		return
	_thing?.RightClickedOn(src, _params)

/mob/proc/MiddleClickOn(atom/_thing, list/_params)
	_thing?.MiddleClickedOn(src, _params)
