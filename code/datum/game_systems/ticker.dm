var/global/datum/game_system/ticker/sys_ticker = new

/datum/game_system/ticker
	name = "Ticker"
	sys_flags = SYSTEM_NO_INIT | SYSTEM_NO_TICK // Master ticker, handles ticking separately (via world/New()).
	var/running = FALSE
	var/list/processing_systems = list()

/datum/game_system/ticker/proc/BeginLoop()
	set waitfor = FALSE
	if(running)
		return FALSE
	running = TRUE
	global.ticking_game_systems = sort_list(global.ticking_game_systems, /proc/cmp_tick_priority_asc)
	while(running)
		Tick()
		sleep(world.tick_lag)
	running = FALSE
	return TRUE

/datum/game_system/ticker/proc/EndLoop()
	if(!running)
		return FALSE
	running = FALSE

/datum/game_system/ticker/Tick()

	if(!length(processing_systems))
		processing_systems = global.ticking_game_systems.Copy()

	var/index = 0
	while(index < length(processing_systems))
		index++
		var/datum/game_system/sys = processing_systems[index]
		sys.Tick()
		// TODO: overtime/time dilation tracking
		if(world.tick_usage >= 75)
			break
	processing_systems.Cut(1, index+1)

/datum/game_system/ticker/Shutdown()
	EndLoop()
	..()
