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

	VAR_PRIVATE/__signal_key
	VAR_PRIVATE/__signal_value

	var/mob/owner
	var/obj/screen/parent
	var/list/children

	var/const/SIGNAL_CLOSE            = 1
	var/const/SIGNAL_SORT             = 2
	var/const/SIGNAL_LEFT             = 3
	var/const/SIGNAL_RIGHT            = 4
	var/const/SIGNAL_CONFIRM          = 5
	var/const/SIGNAL_HOTBAR           = 6
	var/const/SIGNAL_TOGGLE_INTERFACE = 7

	var/const/INTERFACE_INVENTORY = 1
	var/const/INTERFACE_SKILLS    = 2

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
	SendSignal()

/obj/screen/LeftClickedOn(mob/_clicker, list/_params)
	if(_clicker.client.__selected_atom)
		return
	. = ..()
	OnClick(_params)
	if(parent && parent != src)
		parent.LeftClickedOn(_clicker, _params)

/obj/screen/proc/UpdateMaptext(_label)
	maptext = isnull(_label) ? null : STYLE_SMALLFONTS_OUTLINE(_label, 7, COLOR_WHITE, COLOR_BLACK)

/obj/screen/proc/UpdateScreenBounds(_width, _height)
	screen_width  = ceil(_width/CELL_SIZE)
	screen_height = ceil(_height/CELL_SIZE)

/obj/screen/proc/SetUIData(_id, _function)
	return

/obj/screen/proc/IsScreenVisible(mob/_viewer)
	return (src in _viewer?.screen_elements)

/obj/screen/ExaminedBy(mob/_user)
	return

/obj/screen/proc/SetSignal(_key, _value)
	__signal_key = _key
	__signal_value = _value

/obj/screen/proc/ReceiveSignal(obj/screen/_origin, _key, _value)
	switch(_key)
		if(SIGNAL_CLOSE)
			if(_value == /obj/screen/button/close::ON_CLOSE_GENERAL)
				owner?.HideScreenElement(src)
			return
		if(SIGNAL_TOGGLE_INTERFACE)
			var/interface
			switch(_value)
				if(INTERFACE_INVENTORY)
					interface = owner?.inventory
				if(INTERFACE_SKILLS)
					interface = owner?.skill_list
			if(interface && owner)
				if(interface in owner.showing_interfaces)
					owner.HideInterface(interface)
				else
					owner.ShowInterface(interface)
			return
	parent?.ReceiveSignal(_origin, _key, _value)

/obj/screen/proc/SendSignal()
	parent?.ReceiveSignal(src, __signal_key, __signal_value)

/obj/screen/proc/ClientMouseUp(location, control, params)
	return
