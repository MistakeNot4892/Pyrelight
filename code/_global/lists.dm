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