var/global/datum/game_system/timers/sys_timers = new

// Extremely naive system - just in place so I can put in proper syntax instead of sleep()

/datum/timer
	var/id = null // TODO: generate sequential ID token to pass back to AddTimer()
	var/ticking = FALSE
	var/datum/callback/callback
	var/time_remaining = 0

/datum/timer/New(datum/callback/_callback, _delay)
	time_remaining = _delay
	callback = _callback
	..()

/datum/timer/proc/Tick()
	time_remaining--
	if(time_remaining <= 0)
		callback.InvokeAsync()
		DISPOSE(src)

/datum/timer/Dispose()
	if(ticking)
		sys_timers.RemoveTimer(src)
	DISPOSE(callback)
	return ..()

/datum/game_system/timers
	name       = "Timers"
	sys_flags  = SYSTEM_NO_INIT 
	tick_delay = 1 // Runs every tick.
	var/list/timers = list()

/datum/game_system/timers/Tick()
	if(!(. = ..()))
		return
	for(var/datum/timer/timer as anything in timers)
		timer.Tick()

/datum/game_system/timers/proc/AddTimer(datum/callback/_callback, _delay)
	var/datum/timer/timer = new(_callback, _delay)
	timers += timer
	timer.ticking = TRUE
	return timer.id

/datum/game_system/timers/proc/RemoveTimer(datum/timer/_timer)
	if(_timer.ticking)
		timers -= _timer
		_timer.ticking = FALSE
		return TRUE
	return FALSE
