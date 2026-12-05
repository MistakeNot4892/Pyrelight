/sing/material
	var/name            = "material"
	var/wall_icon       = 'icons/turfs/_wall.dmi'
	var/floor_icon      = 'icons/turfs/_floor.dmi'
	var/floor_states    = 1
	var/floor_layer     = null
	var/floor_has_edges = FALSE
	var/color           = COLOR_WHITE

/sing/material/Initialise()
	. = ..()
	floor_has_edges = check_state_in_icon("edges", floor_icon)
	floor_states = length(icon_states(floor_icon) - list("edges", "map", "gleam"))

/sing/material/Validate()
	. = ..()
	if(floor_has_edges && !isnum(floor_layer))
		. += "floor_icon '[floor_icon]' has edges but floor_layer is not set"

	if(floor_icon)
		if(!check_state_in_icon("map", floor_icon))
			. += "no map state in floor_icon '[floor_icon]'"
	else
		. += "no floor_icon set"

	if(wall_icon)
		if(!check_state_in_icon("map", wall_icon))
			. += "no map state in wall_icon '[wall_icon]'"
	else
		. += "no wall_icon set"
