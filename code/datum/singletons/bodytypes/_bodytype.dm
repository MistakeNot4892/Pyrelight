/sing/bodytype
	abstract_type = /sing/bodytype
	var/name
	var/offset_x = 0
	var/offset_y = 8
	var/alist/icons = alist(
		/sing/sprite_accessory_category/skin                 = 'icons/mobs/androgyne/body.dmi',
		/sing/sprite_accessory_category/eyes                 = 'icons/mobs/androgyne/eyes.dmi',
		/sing/sprite_accessory_category/hair                 = 'icons/mobs/androgyne/hair.dmi',
		/sing/sprite_accessory_category/hair_accessory       = 'icons/mobs/androgyne/hair.dmi'
	)
	var/alist/default_sprite_accessories = alist(
		/sing/sprite_accessory/eyes/default::uid             = "#ff0000",
		/sing/sprite_accessory/head/hair/bald::uid           = "#00ff00",
		/sing/sprite_accessory/head/hair_accessory/none::uid = "#0000ff"
	)

/sing/bodytype/Validate()
	. = ..()
	if(!name)
		. += "No name set."
	if(!islist(default_sprite_accessories))
		. += "Null or malformed default_sprite_accessories."
	if(!length(icons))
		. += "Null or empty icons alist."

/sing/bodytype/proc/GetDefaultSpriteAccessories()
	return default_sprite_accessories.Copy()
