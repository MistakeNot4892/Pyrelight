/sing/sprite_accessory_category/hair_accessory
	name                      = "Hair Accessory"
	desc                      = "hair accessories"
	accessory_root_type       = /sing/sprite_accessory/head/hair_accessory
	default_accessory_type    = /sing/sprite_accessory/head/hair_accessory/none
	default_layering_priority = 3

/sing/sprite_accessory/head/hair_accessory
	abstract_type = /sing/sprite_accessory/head/hair_accessory
	accessory_category = /sing/sprite_accessory_category/hair_accessory

/sing/sprite_accessory/head/hair_accessory/none
	name = "none"
	uid = "sp_ac_hair_ac_none"

/sing/sprite_accessory/head/hair_accessory/sticks
	name = "chopsticks"
	icon = 'icons/mobs/androgyne/hair_sticks.dmi'
	uid = "sp_ac_hair_ac_sticks"
	suggested_colours = list("#ac2823")
