/datum/battle

	var/list/participants = list()
	var/datum/battle_profile/current_participant
	var/battle_state = BATTLE_SETUP
	var/battle_started = 0
	var/turn_started = 0
	var/turn_limit = 10 SECONDS

	var/const/BATTLE_SETUP     = 0
	var/const/BATTLE_PRE_TURN  = 1
	var/const/BATTLE_TURN      = 2
	var/const/BATTLE_POST_TURN = 3
	var/const/BATTLE_RESULTS   = 4
	var/const/BATTLE_CLEANUP   = 5

/datum/battle/New()
	. = ..()
	sys_battles.AddBattle(src)
	battle_started = world.time
	battle_state = BATTLE_SETUP

/datum/battle/Dispose()
	. = ..()
	sys_battles.RemoveBattle(src)
	if(battle_state != BATTLE_CLEANUP)
		CleanupBattle()

/datum/battle/proc/AddParticipant(mob/creature/_combatant)
	for(var/datum/battle_profile/profile as anything in participants)
		if(profile.combatant == _combatant)
			return FALSE
	participants += new /datum/battle_profile(_combatant, _combatant.GetInitiativeScore())

/datum/battle/proc/RemoveParticipant(mob/creature/_combatant)
	for(var/datum/battle_profile/profile as anything in participants)
		if(profile.combatant == _combatant)
			DISPOSE(profile)
			participants -= profile
			return TRUE
	return FALSE

/datum/battle/proc/PrepareBattle()
	battle_state = BATTLE_PRE_TURN

/datum/battle/proc/CleanupBattle()
	battle_state = BATTLE_CLEANUP
	for(var/datum/battle_profile/profile as anything in participants)
		DISPOSE(profile)
	participants.Cut()
	DISPOSE(src)

/datum/battle/proc/StartTurn()
	turn_started = world.time
	if(isnull(current_participant))
		current_participant = participants[1]
	current_participant.TurnStarted(src)
	battle_state = BATTLE_TURN

/datum/battle/proc/HandleTurn()
	if(isnull(current_participant) || (world.time - turn_started) >= turn_limit)
		return TRUE
	return current_participant.HandleTurn(src)

/datum/battle/proc/EndTurn()
	battle_state = BATTLE_POST_TURN
	current_participant?.TurnEnded(src)

/datum/battle/proc/NextTurn()
	current_participant = next_in_list(current_participant, participants)
	battle_state = BATTLE_PRE_TURN

/datum/battle/proc/FinishBattle()
	battle_state = BATTLE_CLEANUP
	CleanupBattle()

/datum/battle/proc/Tick()

	if(!length(participants))
		CleanupBattle()
		return

	switch(battle_state)
		if(BATTLE_SETUP)
			PrepareBattle()
		if(BATTLE_PRE_TURN)
			StartTurn()
		if(BATTLE_TURN)
			if(HandleTurn())
				EndTurn()
		if(BATTLE_POST_TURN)
			NextTurn()
		if(BATTLE_RESULTS)
			FinishBattle()
		if(BATTLE_CLEANUP)
			return
