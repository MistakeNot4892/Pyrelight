/proc/get_ui_state_from_dimension(_x, _y, _w, _h)
	if(_x == 1)
		if(_y == 1)
			return "southwest"
		if(_y == _h)
			return "northwest"
		return "west"
	if(_x == _w)
		if(_y == 1)
			return "southeast"
		if(_y == _h)
			return "northeast"
		return "east"
	if(_y == 1)
		return "south"
	if(_y == _h)
		return "north"
	return "fill"

/obj/screen
	icon = 'icons/screen/box.dmi'
	icon_state = "blank"
	abstract_type = /obj/screen

	maptext_x = 4
	maptext_y = 4

	var/screen_width  = 0
	var/screen_height = 0
	var/const/CELL_SIZE = 8

	var/mob/owner
	var/obj/screen/parent
	var/list/children

/obj/screen/Initialise(atom/_loc, _mat, mob/_owner, obj/screen/_parent, _label, _width = 0, _height = 0)
	. = ..(_loc, _mat)
	owner = _owner
	if(istype(_parent))
		parent = _parent
		LAZYDISTINCTADD(_parent.children, src)
	UpdateScreenBounds(_width, _height)
	UpdateIcon(_regenerate_overlays = TRUE)
	UpdateMaptext(_label)

/obj/screen/proc/OnClick(params)
	return

/obj/screen/LeftClickedOn(mob/_clicker, list/_params)
	if(_clicker.client.__selected_atom)
		return
	. = ..()
	OnClick(_params)
	if(parent && parent != src)
		parent.LeftClickedOn(_clicker, _params)

/obj/screen/proc/UpdateMaptext(_label)
	maptext = STYLE_SMALLFONTS_OUTLINE(_label, 7, COLOR_WHITE, COLOR_BLACK)

/obj/screen/proc/UpdateScreenBounds(_width, _height)
	screen_width  = ceil(_width/CELL_SIZE)
	screen_height = ceil(_height/CELL_SIZE)

/obj/screen/proc/SetUIData(_id, _function)
	return

/obj/screen/proc/IsScreenVisible(mob/_viewer)
	return (src in _viewer?.screen_elements)

/obj/screen/ExaminedBy(mob/_user)
	return
