/sing/keybind/hotbar
	abstract_type = /sing/keybind/hotbar
	var/hotbar_index

/sing/keybind/hotbar/InvokeBind(mob/_invoker, _key_state, _key_down_at, _ctrl_down, _alt_down, _shift_down)
	if(!istype(_invoker, /mob/physical))
		return
	var/mob/physical/hotbar_owner = _invoker
	for(var/obj/screen/button/hotbar_cell/hotbar in hotbar_owner.hotbar?.hotbar_boxes)
		if(hotbar.index == hotbar_index)
			hotbar.LeftClickedOn(_invoker)
			return

/sing/keybind/hotbar/one
	name = "Hotbar 1"
	desc = "Activate hotbar slot 1."
	hotbar_index = 1
	associated_keys = list("1")

/sing/keybind/hotbar/two
	name = "Hotbar 2"
	desc = "Activate hotbar slot 2."
	hotbar_index = 2
	associated_keys = list("2")

/sing/keybind/hotbar/three
	name = "Hotbar 3"
	desc = "Activate hotbar slot 3."
	hotbar_index = 3
	associated_keys = list("3")

/sing/keybind/hotbar/four
	name = "Hotbar 4"
	desc = "Activate hotbar slot 4."
	hotbar_index = 4
	associated_keys = list("4")

/sing/keybind/hotbar/five
	name = "Hotbar 5"
	desc = "Activate hotbar slot 5."
	hotbar_index = 5
	associated_keys = list("5")

/sing/keybind/hotbar/six
	name = "Hotbar 6"
	desc = "Activate hotbar slot 6."
	hotbar_index = 6
	associated_keys = list("6")

/sing/keybind/hotbar/seven
	name = "Hotbar 7"
	desc = "Activate hotbar slot 7."
	hotbar_index = 7
	associated_keys = list("7")

/sing/keybind/hotbar/eight
	name = "Hotbar 8"
	desc = "Activate hotbar slot 8."
	hotbar_index = 8
	associated_keys = list("8")

/sing/keybind/hotbar/nine
	name = "Hotbar 9"
	desc = "Activate hotbar slot 9"
	hotbar_index = 9
	associated_keys = list("9")

/sing/keybind/hotbar/zero
	name = "Hotbar 0"
	desc = "Activate hotbar slot 0."
	hotbar_index = 0
	associated_keys = list("0")
