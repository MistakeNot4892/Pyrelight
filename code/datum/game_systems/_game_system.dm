var/global/list/_all_game_systems = list()
var/global/list/_ticking_game_systems = list()

/datum/game_system
	var/name
	var/initialised = FALSE
	var/sys_flags = SYSTEM_NO_TICK
	var/init_priority = 0
	var/next_run = 0
	var/tick_delay = 0
	var/tick_priority = 0

/datum/game_system/GetSortValue()
	return init_priority

/datum/game_system/New()
	global._all_game_systems += src
	if(!(sys_flags & SYSTEM_NO_TICK))
		global._ticking_game_systems += src

/datum/game_system/proc/Tick()
	if(world.time >= next_run) 
		next_run = world.time + tick_delay
		return TRUE
	return FALSE

/datum/game_system/proc/Initialise()
	var/start_time = world.time
	Setup()
	to_log("Initialised [name] in [round((world.time - start_time)/10, 1)] second\s.")
	initialised = TRUE

/datum/game_system/proc/Setup()
	return

/datum/game_system/proc/Shutdown()
	to_log("Shutting down [name]...")
