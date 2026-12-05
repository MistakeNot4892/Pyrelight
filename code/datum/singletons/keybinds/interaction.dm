/sing/keybind/interact
	name = "Interact"
	desc = "Attempts to interact with items on the turf you are facing."
	associated_keys = list("X")

/sing/keybind/interact/InvokeBind(mob/_invoker, _key_state, _key_down_at, _ctrl_down, _alt_down, _shift_down)
	. = ..()
	var/turf/facing_turf = get_step(get_turf(_invoker), _invoker.dir)
	if(_invoker.AdjacentTo(facing_turf))
		for(var/atom/movable/thing in facing_turf.GetInteractiveContents())
			if(thing.InteractedWith(_invoker))
				return
	facing_turf = get_turf(_invoker)
	for(var/atom/movable/thing in facing_turf.GetInteractiveContents())
		if(thing.InteractedWith(_invoker))
			return
