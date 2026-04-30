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

// Not offsets are doubled on the X-axis for some fucking reason
var/global/alist/directional_offsets = alist(
	(ISO_NORTH)     = list(   0,  16),
	(ISO_SOUTH)     = list(   0, -16),
	(ISO_EAST)      = list(  32,   0),
	(ISO_WEST)      = list( -32,   0),
	(ISO_NORTHEAST) = list(  16,   8),
	(ISO_NORTHWEST) = list( -16,   8),
	(ISO_SOUTHEAST) = list(  16,  -8),
	(ISO_SOUTHWEST) = list( -16,  -8)
)

var/global/list/reverse_dir = list(
	2,  1,  3,  8, 10,  9, 11,  4,  6,  5,  7, 12, 14, 13, 15,
	32, 34, 33, 35, 40, 42,	41, 43, 36, 38, 37, 39, 44, 46, 45, 47,
	16, 18, 17, 19, 24, 26, 25, 27, 20, 22, 21,	23, 28, 30, 29, 31,
	48, 50, 49, 51, 56, 58, 57, 59, 52, 54, 53, 55, 60, 62, 61, 63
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