/sing
	abstract_type = /sing
	var/uid

/sing/proc/Initialise()
	return INIT_GOOD

/sing/GetSortValue()
	return uid

/sing/proc/Validate()
	return list()

// TODO: non-shit sort proc
/proc/sort_instance_list(list/_list, _varname)

	if(!islist(_list) || !length(_list))
		return _list

	var/list/to_sort = _list.Copy()
	_list.Cut()

	for(var/datum/thing in to_sort)
		var/thing_val = _varname ? thing.vars[_varname] : thing.GetSortValue()
		var/inserted = FALSE
		for(var/i = 1 to length(_list))
			var/datum/other_thing = _list[i]
			if(thing_val <= other_thing.GetSortValue())
				_list.Insert(i, thing)
				inserted = TRUE
				break
		if(!inserted)
			_list += thing

	return _list