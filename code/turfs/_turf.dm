/turf
	icon = 'icons/turfs/_floor.dmi'
	icon_state = "map"
	var/sing/material/wall_material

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
	else
		SetIcon(initial(icon))
		SetIconState(initial(icon_state))
		SetLayer(initial(layer))

/turf/RegenerateOverlays()

	var/list/floor_edge_overlays = list()
	var/list/wall_overlays       = list()

	// Update our overlays to show our edges.
	if(istype(wall_material))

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

	else if(istype(material) && !isnull(material.floor_layer) && material.floor_has_edges)

		var/list/edge_directions = list()

		for(var/neighbor_dir in global.all_directions)
			var/turf/neighbor = get_step(src, neighbor_dir)
			if(!istype(neighbor) || !istype(neighbor.material) || istype(neighbor.wall_material))
				continue
			if(material == neighbor.material)
				continue
			if(!isnull(neighbor.material.floor_layer) && material.floor_layer < neighbor.material.floor_layer)
				continue
			edge_directions += neighbor_dir

		for(var/neighbor_dir in edge_directions)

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

			var/list/offsets = directional_offsets[neighbor_dir]
			floor_edge_overlays += image(icon = material.floor_icon, icon_state = "edges", dir = neighbor_dir, pixel_x = offsets[1], pixel_y = offsets[2])

	current_overlays  = alist(1 = floor_edge_overlays, 2 = wall_overlays)
	current_underlays = alist()
