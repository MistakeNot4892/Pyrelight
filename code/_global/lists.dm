var/global/list/dead_mob_list = list()
var/global/list/clients = list()


var/global/list/all_directions = list(
	NORTH, 
	SOUTH, 
	EAST, 
	WEST, 
	NORTHEAST, 
	NORTHWEST, 
	SOUTHEAST,
	SOUTHWEST
)

var/global/list/corner_directions = list(
	NORTHWEST, 
	SOUTHEAST, 
	NORTHEAST, 
	SOUTHWEST
)


var/static/alist/directional_offsets = alist(
	(NORTH)     = list(  0,  32),
	(SOUTH)     = list(  0, -32),
	(EAST)      = list( 32,   0),
	(WEST)      = list(-32,   0),
	(NORTHEAST) = list( 32,  32),
	(NORTHWEST) = list(-32,  32),
	(SOUTHEAST) = list( 32, -32),
	(SOUTHWEST) = list(-32, -32)
)

/proc/assoc_list_to_linear(list/_list)
	. = list()
	for(var/key in _list)
		. += _list[key]

/proc/next_in_list(_elem, list/_list, _assoc = FALSE)
	if(_assoc)
		_list = assoc_list_to_linear(_list)
	var/pos = _list.Find(_elem)
	if(pos == 0)
		return null
	if(pos == length(_list))
		return _list[1]
	return _list[pos+1]

/proc/prev_in_list(_elem, list/_list, _assoc = FALSE)
	if(_assoc)
		_list = assoc_list_to_linear(_list)
	var/pos = _list.Find(_elem)
	if(pos == 0)
		return null
	if(pos == 1)
		return _list[length(_list)]
	return _list[pos-1]