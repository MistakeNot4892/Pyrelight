/obj/screen/bar/abilities
	screen_loc = "CENTER,BOTTOM:4"

/obj/screen/bar/abilities/CreateBarElements()
	. = list()
	for(var/i = 1 to 10)
		var/index = i % 10
		. += new /obj/screen/button/hotbar_cell(null, null, owner, src, "<center>[index]</center>", hotbar_box_size, hotbar_box_size, index)

/obj/screen/bar/abilities/proc/SetHotbarAbility(sing/ability/_ability, _index)
	if(_ability)
		_ability = RESOLVE_TO_SINGLETON(_ability)
		if(!istype(_ability))
			CRASH("Invalid ability supplied to SetHotbarAbility().")
	var/obj/screen/button/hotbar_cell/cell = __cells[_index]
	cell?.SetAbility(_ability)

/obj/screen/bar/abilities/proc/InvokeHotbarCell(_index, mob/_invoker)
	var/obj/screen/button/hotbar_cell/cell = __cells[_index]
	cell?.LeftClickedOn(_invoker)

/obj/screen/bar/abilities/ReceiveSignal(obj/screen/_origin, _key, _value)
	if(_key == SIGNAL_HOTBAR)
		var/obj/screen/button/hotbar_cell/cell = __cells[_value]
		cell?.ability?.InvokeAbility(owner)
		return
	. = ..()

/obj/screen/bar/abilities/proc/SerializeHotbar()
	. = alist()
	for(var/key,elem in __cells)
		var/obj/screen/button/hotbar_cell/cell = elem
		.[key] = cell.ability?.uid
