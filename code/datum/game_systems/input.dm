var/global/datum/game_system/input/sys_input = new

/datum/game_system/input
	name = "Input"
	sys_flags = SYSTEM_NO_INIT
	tick_delay = 0 // Run every frame if possible.

/datum/game_system/input/Tick()
	if(!(. = ..()))
		return
	for(var/client/client in global.clients)
		client.CheckInputs()
