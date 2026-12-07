//Sorts an associative list alphabetically
/proc/sort_associated_list(var/list/_list)
	var/list/sorted = list()
	var/list/keys = sort_keys(_list)
	for(var/i = 1 to keys.len)
		var/key = keys[i]
		sorted[key] = _list[key]
	return sorted

//Returns a list of keys from an associative list, sorted via comparator (defaults to alphabetically)
/proc/sort_keys(var/list/_list, _comparator = /proc/cmp_string_asc)
	var/list/keys = list()
	keys.len = _list.len
	for(var/i = 1, i <= _list.len, i++)
		var/v = _list[i]
		keys[i] = v
	return sort_list(keys, _comparator)

/proc/sort_list(var/list/_list, _comparator = /proc/cmp_string_asc)
	if(!istype(_list, /list) || length(_list) <= 1)
		return _list
	for(var/i = 1 to _list.len)
		for(var/j = i+1 to _list.len)
			if(call(_comparator)(_list[j], _list[i]) < 0)
				_list.Swap(j, i)
	return _list

/proc/shuffle(var/list/shuffling)
	if(!islist(shuffling) || !shuffling.len)
		return shuffling
	shuffling = shuffling.Copy()
	for(var/i=1;i<shuffling.len;i++)
		shuffling.Swap(i, rand(i,shuffling.len))
	return shuffling

/proc/cmp_movable_asc(atom/movable/_a, atom/movable/_b)
	if(_a.IsStackable() && _b.IsStackable() && _a.CanStackWith(_b) && _b.CanStackWith(_a))
		return cmp_numeric_desc(_a.GetAmount(), _b.GetAmount())
	return cmp_string_asc(initial(_a.name), initial(_b.name))

/proc/cmp_numeric_asc(_a, _b)
	return _a - _b

/proc/cmp_numeric_desc(_a, _b)
	return _b - _a

/proc/cmp_tick_priority_asc(datum/game_system/_a,datum/game_system/_b)
	return _a.tick_priority - _b.tick_priority

/proc/cmp_string_asc(_a, _b)
	return sorttext(_b, _a)

/proc/cmp_singleton_asc(sing/_a, sing/_b)
	return cmp_string_asc(_a.GetSortValue(), _b.GetSortValue())

/proc/cmp_game_system_asc(datum/game_system/_a, datum/game_system/_b)
	return _a.init_priority - _b.init_priority
