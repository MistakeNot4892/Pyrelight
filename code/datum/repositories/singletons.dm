var/global/datum/repository/singletons/repo_singletons = new

/datum/repository/singletons
	name = "Singletons"
	repo_flags = REPO_NO_INIT
	var/alist/singletons = alist()
	var/alist/singletons_by_type = alist()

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
	. = singletons_by_type[_sing]
	if(!.)
		. = list()
		for(var/singtype in typesof(_sing))
			var/sing/sing = GetSingleton(singtype)
			if(istype(sing))
				LAZYADD(., sing)
		singletons_by_type[_sing] = .

/sing
	abstract_type = /sing

/sing/proc/Initialise()
	return INIT_GOOD
