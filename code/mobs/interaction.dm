/mob/proc/LeftClickOn(var/atom/_thing, list/_params)
	_thing?.LeftClickedOn(src, _params)

/mob/proc/RightClickOn(atom/_thing, list/_params)
	if(client?.__selected_atom)
		client.SetSelectedAtom(null, null)
		return
	_thing?.RightClickedOn(src, _params)

/mob/proc/MiddleClickOn(atom/_thing, list/_params)
	_thing?.MiddleClickedOn(src, _params)
