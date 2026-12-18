/sing/keybind/interface
	abstract_type = /sing/keybind/interface

/sing/keybind/interface/proc/GetInterface(mob/_invoker)
	return

/sing/keybind/interface/InvokeBind(mob/_invoker, _key_state, _key_down_at, _ctrl_down, _alt_down, _shift_down)
	. = ..()
	if(!istype(_invoker))
		return
	var/datum/interface/interface = GetInterface(_invoker)
	if(!istype(interface))
		return
	if(interface in _invoker.showing_interfaces)
		_invoker.HideInterface(interface)
	else
		_invoker.ShowInterface(interface)

/sing/keybind/interface/inventory
	name = "Inventory"
	desc = "Opens or closes your personal inventory."
	associated_keys = list("I")

/sing/keybind/interface/inventory/GetInterface(mob/_invoker)
	return _invoker.inventory

/sing/keybind/interface/skill_list
	name = "Skill List"
	desc = "Opens or closes your personal skill list."
	associated_keys = list("P")

/sing/keybind/interface/skill_list/GetInterface(mob/_invoker)
	return _invoker.skill_list

/sing/keybind/interact
	name = "Interact"
	desc = "Attempts to interact with items on the turf you are facing."
	associated_keys = list("X")

/sing/keybind/interact/InvokeBind(mob/_invoker, _key_state, _key_down_at, _ctrl_down, _alt_down, _shift_down)
	. = ..()
	var/turf/facing_turf = get_step(GET_TURF(_invoker), _invoker.dir)
	if(_invoker.IsAdjacentTo(facing_turf))
		for(var/atom/movable/thing in facing_turf.GetInteractiveContents())
			if(thing.InteractedWith(_invoker))
				return
	facing_turf = GET_TURF(_invoker)
	for(var/atom/movable/thing in facing_turf.GetInteractiveContents())
		if(thing.InteractedWith(_invoker))
			return
