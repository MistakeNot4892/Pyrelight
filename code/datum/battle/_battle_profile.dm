/datum/battle_profile
	var/initiative_score
	var/mob/physical/combatant

/datum/battle_profile/New(mob/physical/_combatant, _init)
	combatant = _combatant
	initiative_score = _init

/datum/battle_profile/proc/TurnStarted(datum/battle/_battle)
	return

/datum/battle_profile/proc/TurnEnded(datum/battle/_battle)
	return

/datum/battle_profile/proc/HandleTurn(datum/battle/_battle)
	return FALSE
