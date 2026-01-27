var/global/datum/repository/players/repo_players = new

/datum/repository/players
	name = "Player Data"
	init_priority = 3
	var/list/player_data_to_setup = list()

/datum/repository/players/Initialise()
	. = ..()
	for(var/datum/player_data/player in player_data_to_setup)
		player.Setup()
	player_data_to_setup.Cut()
