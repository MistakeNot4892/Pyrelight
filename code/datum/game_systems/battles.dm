var/global/datum/game_system/battles/sys_battles = new

/datum/game_system/battles
	name = "Battles"
	sys_flags = SYSTEM_NO_INIT
	tick_delay = 1 SECOND
	var/list/processing_battles = list()

/datum/game_system/battles/Tick()
	for(var/datum/battle/battle in processing_battles)
		battle.Tick()

/datum/game_system/battles/proc/AddBattle(datum/battle/_battle)
	processing_battles[_battle] = TRUE

/datum/game_system/battles/proc/RemoveBattle(datum/battle/_battle)
	if(processing_battles[_battle])
		processing_battles -= _battle
		DISPOSE(_battle)
