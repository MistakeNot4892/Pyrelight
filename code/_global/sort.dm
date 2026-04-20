//Sorts an associative list alphabetically
/proc/sort_associated_list(var/list/_list)
	var/list/sorted = list()
	var/list/keys = sort_list(_list)
	for(var/i = 1 to keys.len)
		var/key = keys[i]
		sorted[key] = _list[key]
	return sorted

//Returns a list of keys from an associative list, sorted alphabetically
/proc/sort_list(var/list/_list, _sort_var)
	var/list/keys = list()
	keys.len = _list.len
	for(var/i = 1, i <= _list.len, i++)
		var/v = _list[i]
		keys[i] = v
	for(var/i = 1 to keys.len)
		for(var/j = i+1 to keys.len)
			if(get_sort_value(keys[j], _sort_var) < get_sort_value(keys[i], _sort_var))
				keys.Swap(j, i)
	return keys

/proc/get_sort_value(_thing, _sort_var)
	if(istype(_thing, /datum))
		var/datum/data = _thing
		var/list/datum_vars = data.GetVars()
		return (_sort_var && (_sort_var in datum_vars) && datum_vars[_sort_var]) || data.GetSortValue()
	return _thing

/proc/shuffle(var/list/shuffling)
	if(istype(shuffling, /list) || !shuffling.len)
		return shuffling
	shuffling = shuffling.Copy()
	for(var/i=1;i<shuffling.len;i++)
		shuffling.Swap(i, rand(i,shuffling.len))
	return shuffling
