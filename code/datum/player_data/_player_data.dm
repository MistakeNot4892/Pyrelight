/datum/player_data
	var/tmp/client/owner
	var/name = "Unknown Adventurer"
	var/brief_desc
	var/verbose_desc
	var/body_color = "#795a3d"
	var/bodytype = /sing/bodytype/androgyne::uid
	var/fps = 60
	var/alist/sprite_accessories

/datum/player_data/New(client/_owner)
	owner = _owner
	if(!repo_players.initialised)
		repo_players.player_data_to_setup += src
	..()

// Called after pref load on /client
/datum/player_data/proc/Setup()
	to_log("Setting up player data for [owner.key]")
	if(isnull(sprite_accessories))
		var/sing/bodytype/body = repo_singletons.GetSingletonByUid(bodytype)
		sprite_accessories = body.GetDefaultSpriteAccessories()
	Validate()
	if(istype(owner.mob, /mob/creature))
		ApplyToMob(owner.mob)

/datum/player_data/proc/Validate()
	return

/datum/player_data/proc/ApplyToMob(mob/creature/_player)
	_player.name = name
	_player.desc = brief_desc
	_player.color = body_color
	_player.SetBodytype(repo_singletons.GetSingletonByUid(bodytype), _skip_update = TRUE)
	_player.UpdateIcon(_update_overlays = FALSE) // Done prior to setting accessories as it modifies icon/state used.
	_player.ClearSpriteAccessories(_skip_update = TRUE)
	for(var/sprite_acc in sprite_accessories)
		var/sing/sprite_accessory/acc = repo_singletons.GetSingletonByUid(sprite_acc)
		if(istype(acc)) 
			_player.AddSpriteAccessory(acc, sprite_accessories[sprite_acc], _skip_update = TRUE)
	_player.UpdateOverlays(_regenerate = TRUE)

/datum/player_data/Serialize()
	. = ..()
	.[nameof(/datum/player_data::name)]               = name
	.[nameof(/datum/player_data::brief_desc)]         = brief_desc
	.[nameof(/datum/player_data::verbose_desc)]       = verbose_desc
	.[nameof(/datum/player_data::sprite_accessories)] = sprite_accessories
	.[nameof(/datum/player_data::body_color)]         = body_color
	.[nameof(/datum/player_data::bodytype)]           = bodytype
	.[nameof(/datum/player_data::fps)]                = fps
