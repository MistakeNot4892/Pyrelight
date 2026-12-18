/obj/screen/interface
	screen_loc = "10:0,10:0"
	var/obj/screen/header/interface/header
	var/datum/interface/showing_interface

/obj/screen/interface/proc/ReturnToPool()
	if(!owner)
		DISPOSE(src)
		return
	showing_interface = null
	vis_contents.Cut() // header will be readded by SetInterface()
	if(!istype(owner, /mob/physical))
		return
	var/mob/physical/creature = owner 
	LAZYDISTINCTADD(creature.inventory_screen_elems, src)

/obj/screen/interface/Dispose()
	DISPOSE_NULL(header)
	vis_contents.Cut()
	return ..()

/obj/screen/interface/proc/SetInterface(datum/interface/_show_inv)
	if(showing_interface == _show_inv)
		return FALSE
	// TODO: Update screen_loc?
	showing_interface = _show_inv
	vis_contents.Cut()
	if(!showing_interface)
		return
	var/newHeight = showing_interface.GetInterfaceHeight()
	var/newWidth  = showing_interface.GetInterfaceWidth()
	UpdateScreenBounds(newWidth, newHeight)
	if(header)
		header.UpdateScreenBounds(newWidth, newHeight)
		header.UpdateMaptext(showing_interface.GetInterfaceTitle())
	var/elems = showing_interface.GetVisibleElements()
	if(elems)
		vis_contents += elems
	if(header)
		vis_contents += header

// Update elems, reset vis_contents()
/obj/screen/interface/Initialise(atom/_loc, _mat, mob/_owner, obj/screen/_parent, _label, _width = 0, _height = 0)
	. = ..()
	header = new(_loc, _mat, _owner, src, "", _width, _height)
	vis_contents += header

/obj/screen/interface/ReceiveSignal(obj/screen/_origin, _key, _value)
	switch(_key)
		if(SIGNAL_CLOSE)
			if(_value == /obj/screen/button/close::ON_CLOSE_INTERFACE)
				owner?.HideInterface(showing_interface)
			return
		if(SIGNAL_SORT)
			showing_interface?.SortInterface()
			return
	return ..()
