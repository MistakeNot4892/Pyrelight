/obj/abstract/panel
	icon = 'icons/screen/box.dmi'
	icon_state = "blank"
	var/panel_width
	var/panel_height
	var/const/CELL_SIZE = 8

/obj/abstract/panel/Initialise(atom/_loc, _mat, _width, _height)
	. = ..()
	panel_width  = ceil(_width /CELL_SIZE)
	panel_height = ceil(_height/CELL_SIZE)
	UpdateIcon(_regenerate_overlays = TRUE)
	
/obj/abstract/panel/RegenerateOverlays()
	var/list/segments = list()
	for(var/cx = 1 to panel_width)
		for(var/cy = 1 to panel_height)
			var/image/segment = image(icon = icon, icon_state = "bar_[get_ui_state_from_dimension(cx, cy, panel_width, panel_height)]")
			segment.pixel_x = (cx-1) * CELL_SIZE
			segment.pixel_y = ((cy-1) * CELL_SIZE) - (panel_height * CELL_SIZE)
			segments += segment
	current_underlays = alist(1 = segments)
