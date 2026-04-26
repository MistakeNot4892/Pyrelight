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
	var/list/available_accessories = list()

/sing/bodytype/Validate()
	. = ..()
	if(!name)
		. += "No name set."
	if(!islist(default_sprite_accessories))
		. += "Null or malformed default_sprite_accessories."
	if(!length(icons))
		. += "Null or empty icons alist."

/sing/bodytype/proc/GetAvailableAccessories(_acc_type)
	. = available_accessories[_acc_type]
	if(!.)
		. = list()
		var/sing/sprite_accessory_category/cat = sys_singletons.GetSingleton(_acc_type)
		for(var/sing/sprite_accessory/acc in sys_singletons.GetSingletonsOfType(cat.accessory_root_type))
			if(acc.IsAvailableTo(src))
				. += acc
		available_accessories[_acc_type] = .

/sing/bodytype/proc/GetDefaultSpriteAccessories()
	
	var/static/list/acc_types = list(
		/sing/sprite_accessory_category/eyes,
		/sing/sprite_accessory_category/hair,
		/sing/sprite_accessory_category/hair_accessory
	)
	. = list()
	for(var/acc_type in acc_types)
		var/list/accs = GetAvailableAccessories(acc_type)
		if(!length(accs))
			continue 
		var/sing/sprite_accessory/acc = pick(accs)
		if(!istype(acc))
			continue
		.[acc.uid] = acc.GetRandomColour()
