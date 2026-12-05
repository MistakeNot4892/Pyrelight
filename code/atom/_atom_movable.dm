/atom/movable
	appearance_flags = LONG_GLIDE
	var/next_move = 0

/atom/movable/proc/GetMovementDelay(_sprinting)
	return _sprinting ? 2 : 5 

/atom/movable/proc/ForceMove(atom/_loc)

	if(loc == _loc)
		return FALSE

	var/is_origin_turf = isturf(loc)
	var/is_destination_turf = isturf(_loc)
	var/is_new_area = (is_origin_turf ^ is_destination_turf) || (is_origin_turf && is_destination_turf && loc.loc != _loc.loc)
	var/atom/origin = loc

	loc = _loc

	if(origin)
		origin.Exited(src, _loc)
		if(is_origin_turf)
			for(var/atom/movable/AM in origin)
				AM.Uncrossed(src)
			if(is_new_area && is_origin_turf)
				origin.loc.Exited(src, _loc)
	if(_loc)
		_loc.Entered(src, origin)
		if(is_destination_turf)
			for(var/atom/movable/AM in loc)
				if(AM != src)
					AM.Crossed(src)
			if(is_new_area && is_destination_turf)
				_loc.loc.Entered(src, origin)
	return TRUE

/atom/movable/TryMove(_dir, atom/_mover, _sprinting)
	if(!dir || world.time < next_move || !isturf(loc))
		return FALSE
	var/atom/current = loc
	var/turf/turf = get_step(loc, _dir)
	if(istype(turf))
		step(src, _dir)
	if(loc == current)
		return FALSE

	if(!_mover || _mover == src)
		var/delay = GetMovementDelay(_sprinting)
		next_move = world.time + delay
		glide_size = (NONUNIT_CEILING((world.icon_size / max((delay), world.tick_lag) * world.tick_lag) - world.tick_lag, 1))

	else if(istype(_mover, /atom/movable))
		var/atom/movable/movable = _mover
		glide_size = movable.glide_size

	return TRUE
