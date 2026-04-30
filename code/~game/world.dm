// #define UNIT_TEST
/world
	fps = 40
	icon_size = 32
	view = 7
	mob = /mob/creature
	map_format = ISOMETRIC_MAP

/world/New()
	..()
	sort_list(global.all_game_systems)
	var/start_init = world.time
	for(var/datum/game_system/sys as anything in global.all_game_systems)
		if(sys.sys_flags & SYSTEM_NO_INIT)
			continue
		sys.Initialise()
	to_log("Initialised game systems in [world.time - start_init] second\s.")
	to_log("Starting ticker.")
	sys_ticker.BeginLoop()

#ifdef UNIT_TEST
	start_unit_tests()
#endif

/world/Del()
	. = ..()
	for(var/datum/game_system/sys as anything in global.all_game_systems)
		if(sys.sys_flags & SYSTEM_NO_SHUTDOWN)
			continue
		sys.Shutdown()
