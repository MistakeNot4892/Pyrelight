var/global/datum/repository/singletons/repo_singletons = new

/datum/repository/singletons
	name = "Singletons"
	init_priority = 1
	var/alist/singletons         = alist()
	var/alist/singletons_by_type = alist()
	var/alist/singletons_by_uid  = alist()

/datum/repository/singletons/proc/GetSingletonByUid(_uid)
	return singletons_by_uid[_uid]

/datum/repository/singletons/Initialise()
	. = ..()
	// Precache uids
	for(var/sing/sing_type as anything in typesof(/sing))
		if(TYPE_IS_ABSTRACT(sing_type) || !sing_type::uid)
			continue
		singletons_by_uid[sing_type::uid] = GetSingleton(sing_type)

/datum/repository/singletons/proc/GetSingleton(_sing)
	var/sing/sing = _sing
	if(TYPE_IS_ABSTRACT(sing))
		return null
	. = singletons[_sing]
	if(!.)
		sing = new _sing
		singletons[_sing] = sing
		sing.Initialise()
		return sing

/datum/repository/singletons/proc/GetSingletonsOfType(_sing)
	var/list/ret = singletons_by_type[_sing]
	if(!ret)
		ret = list()
		for(var/singtype in typesof(_sing))
			var/sing/sing = GetSingleton(singtype)
			if(istype(sing))
				LAZYADD(., sing)
		singletons_by_type[_sing] = sort_instance_list(ret)
	return ret.Copy() // Do not mutate the record
