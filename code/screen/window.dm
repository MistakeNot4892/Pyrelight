/obj/screen/window
	screen_loc = "0:0,0:0"

/obj/screen/window/Initialise(atom/_loc, _mat, mob/_owner, obj/screen/_parent, _label, _width = 0, _height = 0, _draggable = TRUE, _closable = TRUE)
	var/header_label = _label
	_label = null // This is passed to the header instead of applied to the window.
	. = ..()
	var/obj/screen/header/header = new(null, null, _owner, src, header_label, _width, _height, _draggable, _closable)
	vis_contents.Add(header)

/obj/screen/window/OnClick(params)
	// Give the window focus, layer it on top somehow
/*
	if(src in owner?.client?.screen)
		owner.client.screen -= src
		owner.client.screen.Insert(1, src)
*/

/obj/screen/window/RegenerateOverlays()
	var/list/segments = list()
	for(var/cx = 1 to screen_width)
		for(var/cy = 1 to screen_height)
			var/image/segment = image(icon = icon, icon_state = "box_[get_ui_state_from_dimension(cx, cy, screen_width, screen_height)]")
			segment.pixel_x = (cx-1)*CELL_SIZE
			segment.pixel_y = (cy-1)*CELL_SIZE
			segments += segment
	current_overlays = alist(1 = segments)
