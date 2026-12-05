// NOTE THAT DRAGGABLE ELEMENTS -MUST- HAVE A SCREEN LOC IN THE FORM OF "X1:X2,Y1:Y2" even if it is "0:0,0:0".
// Otherwise the dragging behavior does not work.

/obj/screen/header
	var/draggable = TRUE
	var/const/MIN_DRAG_TIME = 2
	var/dragging = FALSE
	var/list/drag_params
	var/last_drag_x = -1
	var/last_drag_y = -1

/obj/screen/header/Initialise(atom/_loc, _mat, mob/_owner, obj/screen/_parent, _label, _width = 0, _height = 0, _draggable = TRUE, _closable = TRUE)
	. = ..()
	draggable = _draggable
	if(_closable)
		vis_contents.Add(new /obj/screen/button/close(null, null, owner, parent))

/obj/screen/header/OnClick(params)
	dragging = 0

/obj/screen/header/MouseDown(location, control, params)
	. = ..()
	if(!dragging && draggable)
		dragging = world.time
		drag_params = params2list(params)

/obj/screen/header/MouseDrop(over_object, src_location, over_location, src_control, over_control, params)
	. = ..()
	if(draggable && parent && islist(drag_params) && (world.time - dragging) > MIN_DRAG_TIME)

		try

			var/list/clickparams           = params2list(params)
			var/list/new_screen_coords     = splittext(clickparams["screen-loc"], ",")
			var/list/new_screen_x          = splittext(LAZYACCESS(new_screen_coords, 1), ":")
			var/list/new_screen_y          = splittext(LAZYACCESS(new_screen_coords, 2), ":")
			var/new_x                      = (text2num(LAZYACCESS(new_screen_x, 1))     * world.icon_size) + text2num(LAZYACCESS(new_screen_x, 2))
			var/new_y                      = (text2num(LAZYACCESS(new_screen_y, 1))     * world.icon_size) + text2num(LAZYACCESS(new_screen_y, 2))

			var/list/current_screen_coords = splittext(parent.screen_loc, ",")
			var/list/current_screen_x      = splittext(LAZYACCESS(current_screen_coords, 1), ":")
			var/list/current_screen_y      = splittext(LAZYACCESS(current_screen_coords, 2), ":")

			to_world("[json_encode(current_screen_x)] [json_encode(current_screen_y)]")
			var/current_x                  = (text2num(LAZYACCESS(current_screen_x, 1)) * world.icon_size) + text2num(LAZYACCESS(current_screen_x, 2))
			var/current_y                  = (text2num(LAZYACCESS(current_screen_y, 1)) * world.icon_size) + text2num(LAZYACCESS(current_screen_y, 2))

			var/list/drag_screen_coords    = splittext(drag_params["screen-loc"], ",")
			var/list/drag_screen_x         = splittext(LAZYACCESS(drag_screen_coords, 1), ":")
			var/list/drag_screen_y         = splittext(LAZYACCESS(drag_screen_coords, 2), ":")
			var/drag_x                     = (text2num(LAZYACCESS(drag_screen_x, 1))    * world.icon_size) + text2num(LAZYACCESS(drag_screen_x, 2))
			var/drag_y                     = (text2num(LAZYACCESS(drag_screen_y, 1))    * world.icon_size) + text2num(LAZYACCESS(drag_screen_y, 2))

			var/move_screen_x = current_x + (new_x - drag_x)
			var/move_screen_y = current_y + (new_y - drag_y)
			parent.SetScreenLoc(floor(move_screen_x/world.icon_size), floor(move_screen_y/world.icon_size), move_screen_x%world.icon_size, move_screen_y%world.icon_size)

		catch()
			; // We don't really care if this throws an error, there's a lot that could break in there and none of it is function-critical.

	dragging = 0

/obj/screen/header/RegenerateOverlays()

	if(!istype(parent))
		current_underlays = null
		return

	var/list/segments = list()
	for(var/cx = 1 to parent.screen_width)
		for(var/cy = 1 to 2)
			var/image/segment = image(icon = icon, icon_state = "bar_[get_ui_state_from_dimension(cx, cy, parent.screen_width, parent.screen_height)]")
			segment.pixel_x = (cx-1) * CELL_SIZE
			segment.pixel_y = ((parent.screen_height - 3) + cy) * CELL_SIZE
			segments += segment
	current_underlays = alist(1 = segments)

/obj/screen/header/UpdateMaptext(_label)
	..()
	maptext_y = (screen_height-2) * CELL_SIZE
	maptext_height = 2 * CELL_SIZE
