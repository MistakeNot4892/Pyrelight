/client
	parent_type = /datum
	show_popup_menus = 0 // So that right-click is passed to Click() properly.

	var/zoom_level = 2
	var/view_x = 0
	var/view_y = 0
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
	. = ..()
	global.clients -= src
	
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
		SavePrefs()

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
	to_chat(mob, "Resized view is: [view]")
	// Workaround for a strange bug
	perspective = MOB_PERSPECTIVE
	eye = mob

/client/proc/ShowMessage(_msg, _msg_type = MESSAGE_VISIBLE)
	to_chat(src, _msg)
