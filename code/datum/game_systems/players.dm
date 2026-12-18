var/global/datum/game_system/players/sys_players = new

/datum/game_system/players
	name = "Player Data"
	init_priority = 3
	var/list/player_data_to_setup = list()

/datum/game_system/players/Initialise()
	. = ..()
	for(var/datum/player_data/player in player_data_to_setup)
		player.Setup()
	player_data_to_setup.Cut()

/datum/game_system/players/Shutdown()
	. = ..()
	var/counter = length(global.clients)
	for(var/client/client in global.clients)
		client.SavePrefs()
	to_log("Saved prefs for [counter] client\s.")
