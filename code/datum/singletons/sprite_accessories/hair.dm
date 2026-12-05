/sing/sprite_accessory_category/hair
	name                      = "Hair"
	desc                      = "hair"
	accessory_root_type       = /sing/sprite_accessory/head/hair
	default_accessory_type    = /sing/sprite_accessory/head/hair/bald
	default_layering_priority = 2

/sing/sprite_accessory/head/hair
	abstract_type = /sing/sprite_accessory/head/hair
	accessory_category = /sing/sprite_accessory_category/hair
	suggested_colours = list(
		"#e3e4d1",
		"#cac274",
		"#966b2c",
		"#b85514",
		"#494545",
		"#4d2c0e",
		"#52994b",
		"#575ec9",
		"#9b469e",
		"#d12130"
	)

/sing/sprite_accessory/head/hair/bald
	name = "bald"
	uid = "sp_ac_hair_bald"

/sing/sprite_accessory/head/hair/short
	name = "short"
	icon = 'icons/mobs/androgyne/hair_short.dmi'
	uid = "sp_ac_hair_short"

/sing/sprite_accessory/head/hair/long
	name = "long"
	icon = 'icons/mobs/androgyne/hair_long.dmi'
	uid = "sp_ac_hair_long"

/sing/sprite_accessory/head/hair/long/styled
	name = "long, styled"
	icon = 'icons/mobs/androgyne/hair_long_styled.dmi'
	uid = "sp_ac_hair_long_styled"
