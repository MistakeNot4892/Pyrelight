/client
	parent_type = /datum
	show_popup_menus = 0 // So that right-click is passed to Click() properly.

	VAR_PRIVATE/performing_inventory_operation
	VAR_PRIVATE/zoom_level = 1
	VAR_PRIVATE/view_x = 0
	VAR_PRIVATE/view_y = 0

	VAR_PRIVATE/__was_dragging_item = FALSE
	VAR_PRIVATE/list/__selected_slots
	VAR_PRIVATE/atom/__selected_atom
	VAR_PRIVATE/obj/abstract/inv_slot/__selected_slot

	var/datum/player_data/player_data
	var/const/PLAYER_DATA_LOC = "data/player_data/"
	var/sing/serde_handler/serde_handler = /sing/serde_handler/json

/client/New()
	..()
	serde_handler = sys_singletons.GetSingleton(serde_handler)
	input_handler = new(src)
	LoadPrefs()
	//fps = player_data.fps
	SetupKeybinds()
	OnResize() // Forces the view to fit the window.
	global.clients += src

/client/Del()
	SavePrefs()
	SetSelectedAtom(null, null)
	global.clients -= src
	. = ..()
	DISPOSE_NULL(player_data)
	
/client/proc/GetPlayerDataLocation()
	return "[PLAYER_DATA_LOC][ckey || "default"].json"

/client/proc/LoadPrefs()
	player_data = new(src)

	var/loaded_data = serde_handler.LoadData(GetPlayerDataLocation())
	if(length(loaded_data))
		player_data.__serde_payload = loaded_data
		player_data.Deserialize()
	else
		player_data.CreateNewPlayer()

	if(sys_players.initialised)
		player_data.Setup()

/client/proc/SavePrefs()
	serde_handler.SaveData(player_data.Serialize(), GetPlayerDataLocation())

/client/verb/OnResize()
	set hidden = TRUE
	var/string = winget(src, "map", "size")
	view_x = ceil(text2num(string) / (world.icon_size * zoom_level))+1
	view_y = ceil(text2num(copytext(string,findtext(string,"x")+1,0)) / (world.icon_size * zoom_level))
	view = "[view_x]x[view_y]"
	mob?.OnWindowResize()
	// Workaround for a strange bug
	perspective = MOB_PERSPECTIVE
	eye = mob

/client/proc/ShowMessage(_msg, _msg_type = MESSAGE_VISIBLE)
	to_chat(src, _msg)


/client/MouseUp(object, location, control, params)
	. = ..()
	if(__was_dragging_item)
		ADD_TIMER(CALLBACK(src, TYPE_PROC_REF(/client, SetSelectedAtom), null, null), 0)
	for(var/obj/screen/elem in (mob.screen_elements | mob.hidden_screen_elements))
		elem.ClientMouseUp(location, control, params)

/client/proc/SetSelectedAtom(atom/_selected, obj/abstract/inv_slot/_slot, _dragging)
	if(__selected_atom == _selected && __selected_slot == _slot)
		return FALSE

	__was_dragging_item = !isnull(_selected) && _dragging

	if(__selected_slots)
		for(var/obj/abstract/inv_slot/slot in __selected_slots)
			slot.Unlock(mob)
		__selected_slots = null

	if(__selected_slot != _slot)
		__selected_slot?.Unlock(mob)
		__selected_slot = _slot
		__selected_slot?.Lock(mob)
	if(__selected_atom != _selected)
		__selected_atom = _selected
		mouse_pointer_icon = istype(__selected_atom) ? get_flattened_icon(__selected_atom) : null
	return TRUE

/client/proc/CanPerformInventoryOperation()
	return !performing_inventory_operation