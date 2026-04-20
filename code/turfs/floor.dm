/turf/floor
	icon = 'icons/turfs/_floor.dmi'
	icon_state = "map"

#define FLOOR_MAP_HELPER(MAT_NAME, MAT) \
/turf/floor/##MAT_NAME {                \
	material = MAT;                     \
	color    = MAT::color;              \
	icon     = MAT::floor_icon;         \
}

FLOOR_MAP_HELPER(dirt,         /sing/material/dirt)
FLOOR_MAP_HELPER(grass,        /sing/material/grass)
FLOOR_MAP_HELPER(root,         /sing/material/root)
FLOOR_MAP_HELPER(sand,         /sing/material/sand)
FLOOR_MAP_HELPER(stone,        /sing/material/stone)
FLOOR_MAP_HELPER(wood,         /sing/material/wood)
FLOOR_MAP_HELPER(water,        /sing/material/water)
FLOOR_MAP_HELPER(brick,        /sing/material/brick)
FLOOR_MAP_HELPER(cobble,       /sing/material/cobble)
FLOOR_MAP_HELPER(tile,         /sing/material/tile)
FLOOR_MAP_HELPER(fancy_carpet, /sing/material/fancy_carpet)
FLOOR_MAP_HELPER(plain_carpet, /sing/material/plain_carpet)

#undef FLOOR_MAP_HELPER