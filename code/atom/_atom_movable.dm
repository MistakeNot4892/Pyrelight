/atom/movable
	appearance_flags = LONG_GLIDE
	var/next_move = 0
	var/throwing

/atom/movable/Dispose()
	if(ismob(loc))
		var/mob/holder = loc
		holder.DropFromInventory(src, _silent = TRUE)
	ForceMove(null)
	return ..()

/atom/movable/proc/GetMovementDelay(_sprinting)
	return _sprinting ? 2 : 5 

/atom/movable/proc/DelayedForceMove(atom/_loc, _delay)
	set waitfor = FALSE
	sleep(_delay)
	if(DISPOSED(src) || DISPOSED(_loc))
		return
	ForceMove(_loc)

/atom/movable/proc/ForceMove(atom/_loc)

	if(!isnull(_loc) && !istype(_loc))
		CRASH("Invalid loc passed to ForceMove!")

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

	UpdateVisFlags()

	if(inventory)
		for(var/mob/viewer in inventory.showing_to)
			if(!inventory.IsAccessible(viewer))
				viewer.HideInventory(inventory)

	return TRUE

/atom/movable/TryMove(_dir, atom/_mover, _sprinting, _ignore_next_move, _override_delay)
	if(!dir || (!_ignore_next_move && world.time < next_move) || !isturf(loc))
		return FALSE
	var/atom/current = loc
	var/turf/turf = get_step(loc, _dir)
	if(istype(turf))
		step(src, _dir)
	if(loc == current)
		return FALSE

	if(!_mover || _mover == src)
		var/delay = isnull(_override_delay) ? GetMovementDelay(_sprinting) : _override_delay
		next_move = world.time + delay
		glide_size = (NONUNIT_CEILING((world.icon_size / max((delay), world.tick_lag) * world.tick_lag) - world.tick_lag, 1))

	else if(istype(_mover, /atom/movable))
		var/atom/movable/movable = _mover
		glide_size = movable.glide_size

	return TRUE

/atom/movable/proc/DropInto(atom/_loc)
	if(!_loc)
		_loc = _loc
	if(_loc)
		_loc.ReceiveDropInto(src)
	else
		ForceMove(null)

/atom/movable/proc/UpdateVisFlags()
	if(isturf(loc))
		vis_flags = initial(vis_flags)
	else
		vis_flags = VIS_INHERIT_ID | VIS_INHERIT_PLANE | VIS_INHERIT_LAYER

/atom/movable/proc/Collected(mob/physical/_holder)
	UpdateIcon()

/atom/movable/proc/Dropped(mob/physical/_holder)
	UpdateIcon()

/atom/movable/proc/TryCombineWithLoc()
	return

// TODO: replace this completely with pixel-precise movements (physics? z-depth with shadow?)
#define THROW_DELAY 1
/atom/movable/proc/ThrowAt(turf/_target, _max_dist = 5)
	set waitfor = FALSE
	throwing = TRUE
	if(!isturf(loc))
		DropInto(loc.loc)
	if(!isturf(loc))
		throwing = FALSE
		return
	_target = GET_TURF(_target)
	if(!istype(_target))
		throwing = FALSE
		return

	var/turf/orig_x = x
	var/turf/orig_y = y

	// Step until we hit an obstacle, or otherwise fail to move.
	var/stepped = 0
	while(_max_dist)
		_max_dist--
		if(loc == _target)
			break
		if(!TryMove(get_dir(GET_TURF(src), _target), _ignore_next_move = TRUE))
			break
		stepped++
		if(DISPOSED(src) || DISPOSED(_target))
			throwing = FALSE
			return

	pixel_x = (orig_x-x) * world.icon_size
	pixel_y = (orig_y-y) * world.icon_size
	animate(src, pixel_x = 0, pixel_y = 0, time = stepped * THROW_DELAY)
	ADD_TIMER(CALLBACK(src, TYPE_PROC_REF(/atom/movable, EndThrow)), stepped * THROW_DELAY)

#undef THROW_DELAY

/atom/movable/proc/EndThrow()
	throwing = FALSE
	TryCombineWithLoc()

/atom/movable/proc/CanBeCollected(mob/_collecting)
	return !INSTANCE_IS_ABSTRACT(src)

/atom/movable/proc/IsStackable()
	return FALSE

/atom/movable/proc/CanStackWith(atom/movable/_other)
	return FALSE

/atom/movable/proc/TryCombine(obj/item/_other)
	if(!_other.IsStackable() || !IsStackable(_other))
		return FALSE
	if(!_other.CanStackWith(src) || !CanStackWith(_other))
		return FALSE
	return CombineWith(_other)

/atom/movable/proc/CombineWith(obj/item/_other)
	return FALSE

/atom/movable/proc/Split(atom/_holder, _amt)
	return FALSE

/atom/movable/proc/TrySplit(mob/_splitter)
	return FALSE

/atom/movable/proc/GetAmount()
	return 1

/atom/movable/Move(NewLoc, Dir, step_x, step_y)
	if(!(. = ..()))
		return
	UpdateVisFlags()
	if(inventory)
		for(var/mob/viewer in inventory.showing_to)
			if(!inventory.IsAccessible(viewer))
				viewer.HideInventory(inventory)

/atom/movable/proc/StepDir(_dir)
	step(src, _dir)

/atom/movable/proc/AnnounceInventoryChange(mob/_user, atom/_last_loc)

	if(loc == _last_loc)
		return
	if(loc == _user)
		if(istype(_last_loc, /atom/movable))
			_user.ShowNearby(
				STYLE_NOTICE("You take [GetName()] from [_last_loc.GetName()]."),
				STYLE_NOTICE("[_user.GetName(_user)] takes [GetName()] from [_last_loc.GetName()].")
			)
		else
			_user.ShowNearby(
				STYLE_NOTICE("You pick up [GetName()]."),
				STYLE_NOTICE("[_user.GetName(_user)] picks up [GetName()].")
			)
	else if(_last_loc == _user)
		if(ismob(loc))
			_user.ShowNearby(
				STYLE_NOTICE("You give [GetName()] to [loc.GetName()]."),
				STYLE_NOTICE("[_user.GetName(_user)] gives [GetName()] to [loc.GetName()].")
			)
		else if(istype(loc, /atom/movable))
			_user.ShowNearby(
				STYLE_NOTICE("You put [GetName()] into [loc.GetName()]."),
				STYLE_NOTICE("[_user.GetName(_user)] puts [GetName()] into [loc.GetName()].")
			)
		else
			_user.ShowNearby(
				STYLE_NOTICE("You drop [GetName()]."),
				STYLE_NOTICE("[_user.GetName(_user)] drop [GetName()].")
			)
