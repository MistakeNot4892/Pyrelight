/sing/keybind/inventory
	name = "Inventory"
	desc = "Opens or closes your personal inventory."
	associated_keys = list("I")

/sing/keybind/inventory/InvokeBind(mob/_invoker, _key_state, _key_down_at, _ctrl_down, _alt_down, _shift_down)
	. = ..()
	if(!istype(_invoker, /mob/physical))
		return
	var/mob/physical/creature = _invoker
	if(creature.inventory in creature.showing_inventories)
		creature.HideInventory(creature.inventory)
	else
		creature.ShowInventory(creature.inventory)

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
