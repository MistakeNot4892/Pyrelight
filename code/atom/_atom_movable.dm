/atom/movable
	var/next_move = 0

/atom/movable/proc/GetMovementDelay()
	return 3 // no inherent delay on moves

/atom/movable/Move()
	if(world.time < next_move || !(. = ..()))
		return
	var/delay = GetMovementDelay()
	next_move = world.time + delay
	glide_size = (NONUNIT_CEILING((world.icon_size / max((delay), world.tick_lag) * world.tick_lag) - world.tick_lag, 1))
