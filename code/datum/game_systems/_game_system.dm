var/global/list/all_game_systems = list()
var/global/list/ticking_game_systems = list()

/datum/game_system
	/// Identifying string.
	var/name
	/// Flag to indicate if this system has initialised already to avoid double inits.
	var/initialised = FALSE
	/// Various flags ( skip Tick() calls, skip Initialise()
	var/sys_flags = SYSTEM_NO_TICK
	/// Point during startup that this subsystem inits. Lower == inits earlier.
	var/init_priority = 0 
	/// Next world.time that this system will expect to run.
	var/next_run = 0
	/// ds between ticks.
	var/tick_delay = 0
	/// Order in the per-tick checking that this system will fire.
	var/tick_priority = 0

/datum/game_system/New()
	global.all_game_systems += src
	if(!(sys_flags & SYSTEM_NO_TICK))
		global.ticking_game_systems += src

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
