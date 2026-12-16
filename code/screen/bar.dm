/obj/screen/bar
	icon_state = "blank"
	abstract_type = /obj/screen/bar
	VAR_PRIVATE/alist/__cells
	var/hotbar_box_size = 32

/obj/screen/bar/proc/CreateBarElements()
	return

/obj/screen/bar/Initialise(atom/_loc, _mat, mob/_owner, obj/screen/_parent, _label, _width = 0, _height = 0)
	. = ..()
	__cells = alist()
	var/list/elems = CreateBarElements()
	var/boxcount = length(elems)
	_width  = boxcount * hotbar_box_size
	_height = hotbar_box_size
	var/offset = (hotbar_box_size / 2) -((boxcount * hotbar_box_size) / 2)
	for(var/i = 1 to boxcount)
		var/index = i % 10
		var/obj/screen/elem = elems[i]
		elem.pixel_x = offset
		offset += hotbar_box_size
		__cells[index] = elem
	vis_contents = elems

/obj/screen/bar/ClientMouseUp(location, control, params)
	. = ..()
	for(var/k,elem in __cells)
		var/obj/screen/cell = elem
		cell.ClientMouseUp(location, control, params)

/obj/screen/bar/Dispose()
	vis_contents.Cut()
	DISPOSE_LIST(__cells)
	return ..()
