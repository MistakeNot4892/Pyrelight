/sing/sprite_accessory/head
	abstract_type = /sing/sprite_accessory/head
	overlay_layer = 3
	icon_key = /sing/bodytype::BT_ICON_HAIR
	var/icon_state

/sing/sprite_accessory/head/GetOverlays(mob/_owner, _state, _color = "#ffffff")
	if(!icon_state)
		return null
	_state = "[_state]_[icon_state]"
	return ..()

/sing/sprite_accessory/head/hair
	abstract_type = /sing/sprite_accessory/head/hair

/sing/sprite_accessory/head/hair/bald
	name = "bald"
	uid = "sp_ac_hair_bald"

/sing/sprite_accessory/head/hair/short
	name = "short"
	icon_state = "short"
	uid = "sp_ac_hair_short"

/sing/sprite_accessory/head/hair/long
	name = "long"
	icon_state = "long"
	uid = "sp_ac_hair_long"

/sing/sprite_accessory/head/hair/long/styled
	name = "long, styled"
	icon_state = "long_styled"
	uid = "sp_ac_hair_long_styled"

/sing/sprite_accessory/head/hair_accessory
	abstract_type = /sing/sprite_accessory/head/hair_accessory
	overlay_layer = 3.1

/sing/sprite_accessory/head/hair_accessory/none
	name = "none"
	uid = "sp_ac_hair_ac_none"

/sing/sprite_accessory/head/hair_accessory/sticks
	name = "chopsticks"
	icon_state = "sticks"
	uid = "sp_ac_hair_ac_sticks"
