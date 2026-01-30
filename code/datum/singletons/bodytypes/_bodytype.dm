/sing/bodytype
	abstract_type = /sing/bodytype
	var/name
	var/alist/icons
	var/offset_x = 0
	var/offset_y = 8
	var/const/BT_ICON_BODY           = 1
	var/const/BT_ICON_EYES           = 2
	var/const/BT_ICON_HAIR           = 3
	var/const/BT_ICON_HAIR_ACCESSORY = 4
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
		. += "Null or empty iconsl alist."

/sing/bodytype/proc/GetDefaultSpriteAccessories()
	return default_sprite_accessories.Copy()
