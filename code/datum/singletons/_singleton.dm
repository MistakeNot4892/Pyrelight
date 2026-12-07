/sing
	abstract_type = /sing
	var/uid

/sing/proc/Initialise()
	return INIT_GOOD

/sing/proc/GetSortValue()
	return uid

/sing/proc/Validate()
	return list()
