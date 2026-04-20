/turf/wall
	density = TRUE
	icon = 'icons/turfs/_wall.dmi'

#define WALL_MAP_HELPER(MAT_NAME, MAT) \
/turf/wall/##MAT_NAME {                \
	wall_material  = MAT;              \
	material       = MAT;              \
	color          = MAT::color;       \
	icon           = MAT::wall_icon;   \
}

WALL_MAP_HELPER(brick,  /sing/material/brick)
WALL_MAP_HELPER(cobble, /sing/material/cobble)
WALL_MAP_HELPER(dirt,   /sing/material/dirt)
WALL_MAP_HELPER(stone,  /sing/material/stone)
WALL_MAP_HELPER(tile,   /sing/material/tile)
WALL_MAP_HELPER(wood,   /sing/material/wood)

#undef WALL_MAP_HELPER
