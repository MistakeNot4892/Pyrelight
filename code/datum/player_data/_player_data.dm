/datum/player_data
	var/tmp/client/owner
	var/name = "David Hasselhoff" // "Unknown Adventurer"
	var/brief_desc
	var/verbose_desc
	var/body_color = "#795a3d"
	var/bodytype = /sing/bodytype/androgyne::uid
	var/fps = 60 // Note that isometric requires 40 until jitter is fixed in BYOND
	var/alist/sprite_accessories
	var/alist/hotbar_order
	VAR_PRIVATE/tmp/__updating_hotbar_order = FALSE

/datum/player_data/New(client/_owner)
	owner = _owner
	if(!sys_players.initialised)
		sys_players.player_data_to_setup += src
	..()

/datum/player_data/proc/CreateNewPlayer()
	body_color = pick("#473422", "#503b28", "#795a3d", "#9c7550", "#ca9e74", "#ebc49f", "#f5dac0")
	bodytype = pick(/sing/bodytype/androgyne::uid, /sing/bodytype/masculine::uid, /sing/bodytype/feminine::uid)
	var/sing/bodytype/body = sys_singletons.GetSingletonByUid(bodytype)
	sprite_accessories = body.GetDefaultSpriteAccessories()
	hotbar_order = alist(
		1 = /sing/ability/debug1::uid,
		2 = /sing/ability/debug2::uid,
		3 = /sing/ability/debug3::uid
	)

// Called after pref load on /client
/datum/player_data/proc/Setup()
	Validate()
	if(istype(owner.mob, /mob/physical))
		ApplyToMob(owner.mob)

/datum/player_data/proc/Validate()
	return

/datum/player_data/proc/ApplyToMob(mob/physical/_player)
	_player.name = name
	_player.desc = brief_desc
	_player.verbose_desc = verbose_desc
	_player.color = body_color
	_player.SetBodytype(sys_singletons.GetSingletonByUid(bodytype), _skip_update = TRUE)
	_player.UpdateIcon(_update_overlays = FALSE) // Done prior to setting accessories as it modifies icon/state used.
	_player.ClearSpriteAccessories(_skip_update = TRUE)
	for(var/sprite_acc in sprite_accessories)
		var/sing/sprite_accessory/acc = sys_singletons.GetSingletonByUid(sprite_acc)
		if(istype(acc)) 
			_player.AddSpriteAccessory(acc, sprite_accessories[sprite_acc], _skip_update = TRUE)
	_player.UpdateOverlays(_regenerate = TRUE)
	_player.SetHotbar(hotbar_order)

/datum/player_data/Serialize()
	. = ..()

	.[nameof(/datum/player_data::name)]               = name
	.[nameof(/datum/player_data::brief_desc)]         = brief_desc
	.[nameof(/datum/player_data::verbose_desc)]       = verbose_desc
	.[nameof(/datum/player_data::sprite_accessories)] = sprite_accessories
	.[nameof(/datum/player_data::body_color)]         = body_color
	.[nameof(/datum/player_data::bodytype)]           = bodytype
	.[nameof(/datum/player_data::fps)]                = fps

	// alist() serde is weird and inconsistent and deserializing seems to produce a list() at times.
	var/list/_hotbar = list()
	for(var/key,elem in hotbar_order)
		_hotbar[elem] = key
	.[nameof(/datum/player_data::hotbar_order)] = _hotbar

/datum/player_data/Deserialize()
	. = ..()
	if(islist(hotbar_order))
		var/list/_hotbar = hotbar_order
		hotbar_order = alist()
		for(var/elem in _hotbar)
			hotbar_order[_hotbar[elem]] = elem

/datum/player_data/proc/UpdateHotbarOrder(alist/_hotbar_abilities)
	set waitfor = FALSE
	if(__updating_hotbar_order)
		return
	__updating_hotbar_order = TRUE
	sleep(1) // Give it a moment for any additional updates in the prior tick to finish.
	hotbar_order = alist()
	for(var/key,elem in _hotbar_abilities)
		var/obj/screen/button/hotbar_cell/cell = elem
		if(istype(cell) && cell.ability?.uid)
			hotbar_order[key] = cell.ability.uid
	__updating_hotbar_order = FALSE
