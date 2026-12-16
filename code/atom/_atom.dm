/atom
	var/datum/interface/inventory/inventory
	var/initialised = FALSE
	var/sing/pronouns/pronouns = /sing/pronouns/neuter
	var/simulated = TRUE

/atom/New()
	..()
	sys_atoms.Queue(src, args)

/atom/movable/proc/SetScreenLoc(_tx, _ty, _px, _py)
	//TODO: clamp to within map bounds.
	screen_loc = "[_tx]:[_px],[_ty]:[_py]"

/atom/proc/Initialise(atom/_loc, _mat)
	initialised = TRUE
	// Initialise material if supplied.
	if(ispath(_mat, /sing/material))
		SetMaterial(_mat)
	else if(ispath(material, /sing/material))
		SetMaterial(material)
	else if(!istype(material))
		SetMaterial(null)

	if(ispath(inventory))
		inventory = new inventory(src)

	return INIT_GOOD

/atom/proc/LateInitialise()
	return INIT_GOOD

/atom/GetName(mob/_viewing, _skip_article = FALSE)
	if(_skip_article)
		return name
	return "\a [name]"

/atom/proc/GetPronouns()
	if(ispath(pronouns))
		SetPronouns(pronouns)
	return pronouns

/atom/proc/SetPronouns(_pronouns)
	var/sing/pronouns/new_pronouns = ispath(_pronouns) ? sys_singletons.GetSingleton(_pronouns) : _pronouns
	if(!istype(new_pronouns))
		new_pronouns = sys_singletons.GetSingleton(initial(pronouns) || /sing/pronouns/neuter)
	if(pronouns != new_pronouns)
		pronouns = new_pronouns
		return TRUE
	return FALSE

/atom/proc/TryMove(_dir, atom/_mover, _sprinting, _ignore_next_move, _override_delay)
	return FALSE // Non-movables can't move!

/atom/proc/TryAcceptItemSlot(mob/_user, obj/abstract/inv_slot/_slot)
	if(_slot?.MoveHeldIntoWorld(_user, GET_TURF(src)))
		_user.client?.SetSelectedAtom(null, null)

// Returns true if the click was 'handled' downstream.
/atom/proc/LeftClickedOn(mob/_clicker, list/_params)

	SHOULD_CALL_PARENT(TRUE)
	if(_clicker.client?.__selected_slot)
		if(!isnull(z)) // Indicates the atom is on a turf, so we have clicked in the game world.
			TryAcceptItemSlot(_clicker, _clicker.client.__selected_slot)
		return TRUE
	
	if(IsAdjacentTo(_clicker))
		InteractedWith(_clicker)
	else
		RemoteInteractedWith(_clicker)
	return TRUE

/atom/proc/MiddleClickedOn(mob/_clicker, list/_params)
	return FALSE

/atom/proc/RightClickedOn(mob/_clicker, list/_params)
	ExaminedBy(_clicker)
	return TRUE

/atom/proc/GetExaminedStrings(mob/_viewer, _distance)
	if(_viewer == src)
		LAZYADD(., STYLE_NOTICE("You're [GetName(_skip_article = TRUE)]!"))
	else
		LAZYADD(., STYLE_NOTICE("That's [GetName()]!"))
	if(desc)
		LAZYADD(., STYLE_NOTICE(desc))

/atom/proc/ExaminedBy(mob/_user)
	var/list/examined_strings = GetExaminedStrings(_user, get_dist(GET_TURF(_user), GET_TURF(src)))
	to_chat(_user, jointext(examined_strings, "<br/>"))

// Returns TRUE if interaction was 'handled' downstream.
/atom/proc/InteractedWith(mob/_user)
	return FALSE

/atom/proc/RemoteInteractedWith(mob/_user)
	return FALSE

/atom/proc/ShowMessage(_msg, _msg_type = MESSAGE_VISIBLE)
	to_chat(src, _msg)

/atom/proc/ShowNearby(_msg_1p, _msg_3p, _msg_type = MESSAGE_VISIBLE)
	_msg_1p ||= _msg_3p
	ShowMessage(_msg_1p, _msg_type)
	if(_msg_3p)
		for(var/mob/viewer in viewers(world.view, GET_TURF(src)))
			if(viewer == src)
				continue
			viewer.ShowMessage(_msg_3p, _msg_type)

/atom/proc/GetVisibleName()
	return name

/atom/proc/SetLayer(_layer)
	if(layer != _layer)
		layer = _layer
		return TRUE
	return FALSE

/atom/proc/SetDir(_dir)
	. = dir != _dir
	if(.)
		dir = _dir

/atom/proc/GetImmediateTurf()
	if(isturf(loc))
		return loc
	return null

/atom/proc/IsAdjacentTo(atom/_other)
	// We are in each other's inventory (or the atom is in our contents)
	if(loc == _other || _other.loc == src)
		return TRUE
	// Check if our turfs are adjacent (not GET_TURF() so deeply nested atoms are inaccessible)
	var/turf/my_turf = GetImmediateTurf()
	var/turf/other_turf = _other.GetImmediateTurf()
	if(!istype(my_turf) || !istype(other_turf))
		return FALSE
	return get_dist(my_turf, other_turf) <= 1

/atom/proc/ReceiveDropInto(atom/movable/_dropping)
	if(loc)
		loc.ReceiveDropInto(_dropping)
	else
		_dropping.ForceMove(src)

// TODO: Sort . by interaction priority
/atom/proc/GetInteractiveContents()
	for(var/atom/thing in contents)
		if(INSTANCE_IS_ABSTRACT(thing))
			continue
		LAZYADD(., thing)

/atom/MouseDrop(over_object, src_location, over_location, src_control, over_control, params)
	SHOULD_CALL_PARENT(TRUE)
	..()
	. = !isnull(over_object) && usr?.client?.__was_dragging_item
	usr?.client?.SetSelectedAtom(null, null)

/atom/proc/IsStackable()
	return FALSE

/atom/proc/GetAmount()
	return 1

/atom/proc/GetMaxAmount()
	return 1

/atom/proc/Split(atom/_holder, _amt)
	return FALSE

/atom/proc/CanBeCollected(mob/_collecting)
	return FALSE

/atom/proc/CanStackWith(atom/movable/_other)
	return FALSE

/atom/proc/TryCombine(obj/item/_other)
	if(!_other.IsStackable() || !IsStackable(_other))
		return FALSE
	if(!_other.CanStackWith(src) || !CanStackWith(_other))
		return FALSE
	return CombineWith(_other)

/atom/proc/CombineWith(obj/item/_other)
	return FALSE

/atom/proc/TrySplit(mob/_splitter)
	return FALSE

/atom/proc/TransferTo(mob/_splitter, atom/_other)
	return FALSE

/atom/proc/RemoveAmount(_amt)
	return FALSE

/atom/proc/AddAmount(_amt)
	return FALSE
