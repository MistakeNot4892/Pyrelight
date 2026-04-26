/sing/sprite_accessory_category
	abstract_type = /sing/sprite_accessory_category
	var/name
	var/desc
	var/accessory_root_type
	var/default_accessory_type
	var/default_layering_priority = 0
	var/render_on_character       = TRUE

/sing/sprite_accessory_category/GetSortValue()
	return default_layering_priority

/sing/sprite_accessory_category/Validate()
	. = ..()
	if(!name)
		. += "No name set."
	if(!desc)
		. += "No desc set."
	if(!ispath(accessory_root_type, /sing/sprite_accessory))
		. += "Null or non-accessory accessory_root_type."
	if(!default_accessory_type)
		. += "Null or non-accessory default_accessory_type."
