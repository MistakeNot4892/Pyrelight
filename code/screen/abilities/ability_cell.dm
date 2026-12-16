/obj/screen/button/hotbar_cell
	name = "hotbar"
	icon = 'icons/screen/hotbar.dmi'
	icon_state = "box"
	var/index
	var/sing/ability/ability

/obj/screen/button/hotbar_cell/Initialise(atom/_loc, _mat, mob/_owner, obj/screen/_parent, _label, _width, _height, _hotbar_index)
	. = ..()
	index = _hotbar_index
	SetSignal(SIGNAL_HOTBAR, _hotbar_index)

/obj/screen/button/hotbar_cell/proc/SetAbility(sing/ability/_ability)
	ability = _ability
	if(ability)
		var/image/ability_overlay = image(ability.icon, ability.icon_state)
		ability_overlay.maptext_x      = maptext_x
		ability_overlay.maptext_y      = maptext_y
		ability_overlay.maptext_width  = maptext_width
		ability_overlay.maptext_height = maptext_height
		ability_overlay.maptext        = STYLE_SMALLFONTS_OUTLINE("<center>[index]</center>", 7, COLOR_WHITE, COLOR_BLACK) 
		SetOverlay(1, ability_overlay)
		UpdateMaptext(null)
	else
		SetOverlay(1, null)
		UpdateMaptext("<center>[index]</center>")

	if(owner?.client?.player_data)
		var/obj/screen/bar/abilities/hotbar = parent
		if(istype(hotbar))
			owner.client.player_data.UpdateHotbarOrder(hotbar.__cells)

/obj/screen/button/hotbar_cell/MouseDrop(over_object, src_location, over_location, src_control, over_control, params)
	. = ..()

	if(over_object == src)
		return

	if(!istype(over_object, /obj/screen/button/hotbar_cell))
		SetAbility(null)
		return

	var/obj/screen/button/hotbar_cell/other_cell = over_object
	var/my_ability = ability
	SetAbility(other_cell.ability)
	other_cell.SetAbility(my_ability)
