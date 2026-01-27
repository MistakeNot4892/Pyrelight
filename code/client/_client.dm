/client
	var/datum/player_data/player_data
	var/const/PLAYER_DATA_LOC = "data/player_data/"

/client/New()
	..()
	LoadPrefs()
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
		to_log("Created default player data for [ckey].")
		SavePrefs()

	if(repo_players.initialised)
		player_data.Setup()

/client/proc/SavePrefs()
	text2file(json_encode(player_data.Serialize()), GetPlayerDataLocation())
