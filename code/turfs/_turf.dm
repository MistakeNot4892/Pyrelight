// TODO: inline all these procs for optimisation
/turf
	icon = 'icons/turfs/_floor.dmi'
	icon_state = "map"
	var/sing/material/wall_material
	var/_first_material_run = TRUE

/turf/Initialise(atom/_loc, _mat, _wall_mat)
	. = ..()
	if(ispath(_wall_mat, /sing/material))
		wall_material = sys_singletons.GetSingleton(_wall_mat)
	else if(ispath(wall_material, /sing/material))
		wall_material = sys_singletons.GetSingleton(wall_material)
	else
		wall_material = null
	return INIT_DEFER

/turf/LateInitialise()
	..()
	if(istype(material) || istype(wall_material))
		UpdateOverlays(_regenerate = TRUE)

/turf/SetMaterial(sing/material/_mat)

	if(!(. = ..()))
		return 

	if(istype(material))
		SetIcon(material.floor_icon)
		if(icon_state == "map")
			SetIconState(num2text(max(1, rand(material.floor_states))))
		SetLayer(TURF_LAYER + material.floor_layer)
	else if(!_first_material_run)
		SetIcon(initial(icon))
		SetIconState(initial(icon_state))
		SetLayer(initial(layer))

	if(_first_material_run)
		_first_material_run = FALSE

/turf/proc/UpdateWallOverlays()
	var/list/wall_overlays = list()
	var/list/connected_neighbors = list()
	for(var/neighbor_dir in global.all_directions)
		var/turf/neighbor = get_step(src, neighbor_dir)
		if(istype(neighbor) && neighbor.density)
			connected_neighbors += neighbor_dir
	for(var/i = 1 to 4)
		var/cdir = global.corner_directions[i]
		var/corner = 0
		if(cdir in connected_neighbors)
			corner |= 2 
		if(turn(cdir,45) in connected_neighbors)
			corner |= 1
		if(turn(cdir,-45) in connected_neighbors)
			corner |= 4
		wall_overlays += image(wall_material.wall_icon, "[corner]", dir = 1<<(i-1))
	current_overlays  = alist(1 = wall_overlays)

/turf/proc/DrawEdgeFrom(turf/_other)
	if(!istype(_other))
		return FALSE
	if(!istype(_other.material) || material == _other.material)
		return FALSE
	if(isnull(_other.material.floor_layer))
		return FALSE
	if(material.floor_layer >= _other.material.floor_layer)
		return FALSE
	return TRUE

/turf/proc/UpdateFloorOverlays()

	var/list/floor_edge_overlays = list()
	var/alist/draw_edge_from_direction = alist()

	for(var/neighbor_dir in global.all_directions)
		var/turf/neighbor = get_step(src, neighbor_dir)
		if(!DrawEdgeFrom(neighbor))
			continue
		draw_edge_from_direction[neighbor.material] ||= list()
		draw_edge_from_direction[neighbor.material] += neighbor_dir

	for(var/mat,edge_directions in draw_edge_from_direction)
		var/sing/material/mat_data = mat
		for(var/neighbor_dir in edge_directions)
			neighbor_dir = global.reverse_dir[neighbor_dir]
			switch(neighbor_dir)
				if(NORTHEAST)
					if(!(NORTH in edge_directions) || !(EAST in edge_directions))
						continue
				if(NORTHWEST)
					if(!(NORTH in edge_directions) || !(WEST in edge_directions))
						continue
				if(SOUTHEAST)
					if(!(SOUTH in edge_directions) || !(EAST in edge_directions))
						continue
				if(SOUTHWEST)
					if(!(SOUTH in edge_directions) || !(WEST in edge_directions))
						continue
			floor_edge_overlays += image(icon = mat_data.floor_icon, icon_state = "edges", dir = neighbor_dir, layer = layer + mat_data.floor_layer)

	current_overlays = alist(1 = floor_edge_overlays)

/turf/RegenerateOverlays()
	current_underlays = alist()
	if(istype(wall_material))
		UpdateWallOverlays()
	else if(istype(material) && !isnull(material.floor_layer))
		UpdateFloorOverlays()
	else
		current_overlays = alist()

/turf/GetImmediateTurf()
	return src

/turf/ReceiveDropInto(atom/movable/_dropping)
	_dropping.ForceMove(src)

/turf/GetName(mob/_viewing, _skip_article = FALSE)
	return name
