/mob/proc/LeftClickOn(var/atom/_thing, list/_params)
	_thing?.LeftClickedOn(src, _params)

/mob/proc/RightClickOn(atom/_thing, list/_params)
	_thing?.RightClickedOn(src, _params)
	return

/mob/proc/MiddleClickOn(atom/_thing, list/_params)
	_thing?.MiddleClickedOn(src, _params)
	return
