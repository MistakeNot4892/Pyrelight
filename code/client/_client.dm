/client
	parent_type = /datum
	show_popup_menus = 0 // So that right-click is passed to Click() properly.
	var/next_click
	var/list/last_click
	var/datum/player_data/player_data
	var/const/PLAYER_DATA_LOC = "data/player_data/"
	var/datum/input_handler/input_handler

/client/New()
	..()
	LoadPrefs()
	SetupKeybinds()
	input_handler = new(src)
	fps = player_data.fps

/client/proc/GetPlayerDataLocation()
	return "[PLAYER_DATA_LOC][ckey || "default"].json"

/client/proc/LoadPrefs()
	player_data = new(src)

	var/loaded_data = safe_file_to_text(GetPlayerDataLocation())
	if(loaded_data)
		player_data.__serde_payload = json_decode(loaded_data)
		player_data.Deserialize()
		to_log("Loaded player data for [ckey]: [json_encode(player_data.__serde_payload)]")
	else
		to_log("Saving new player data for [ckey].")
		player_data.CreateNewPlayer()
		SavePrefs()

	if(sys_players.initialised)
		to_log("initialising player data")
		player_data.Setup()

/client/proc/SavePrefs()
	text2file(json_encode(player_data.Serialize()), GetPlayerDataLocation())

/client/Click(object,location,control,params)
	last_click = params2list(params)
	if(world.time > next_click)
		next_click = world.time + 1
		input_handler.OnClick(object, location, control, params)