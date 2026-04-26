/client/proc/StartViewVars()
	set waitfor = FALSE
	set name = "View Variables"
	set category = "Debug"
	if(!CheckAdminPermission(PERMISSIONS_DEBUG))
		return
	if(istype(input_handler, /datum/input_handler/view_vars))
		to_chat(src, "Canceled View Variables window.")
		input_handler = new(src)
	else
		to_chat(src, "The next atom you click will open the View Variables window.")
		input_handler = new /datum/input_handler/view_vars(src)

/client/verb/ViewGlobalVars()
	set name = "View Global Variables"
	set category = "Debug"
	if(CheckAdminPermission(PERMISSIONS_DEBUG))
		ViewVars(sys_singletons.GetSingleton(/sing/global_vars))

/client/proc/ViewVars(object)
	if(object)
		var/window_ref = "vars-\ref[object]"
		if(!winexists(src, window_ref))
			winclone(src, "varswindow", window_ref)
		if(winget(src, window_ref, "is-visible") == "false")
			winset(src, window_ref, "is-visible=true")
		winset(src, window_ref, "title=\"View Vars: [object]\"")
		winset(src, "[window_ref]", "on-close=\"CloseVarsWindow [window_ref]\"")
		winset(src, "[window_ref].varsrefresh", "command=\"ToggleVarsRefresh [window_ref]\"")
		TO_OUTPUT(src, object, "[window_ref].varselected")
		winset(src,"[window_ref].varsgrid","cells=2x0")
		TO_OUTPUT(src, "Name", "[window_ref].varsgrid:1,1")
		TO_OUTPUT(src, "Value", "[window_ref].varsgrid:2,1")
		UpdateViewVars(object)
	input_handler = new(src) // Replaces the VV handler.

/client/proc/UpdateViewVars(object, win_ref)
	set waitfor = FALSE
	set background = TRUE

	var/datum/data = object
	if(!istype(data))
		if(win_ref)
			winset(src, win_ref, "title=\"View Vars: (Deleted)\"")
		return

	var/window_ref = "vars-\ref[data]"
	var/list/datum_vars = data.GetVars()
	var/list/keylist = sort_list(datum_vars)

	var/first_run = TRUE
	while(data && winexists(src, window_ref) && (winget(src, "[window_ref].varsrefresh", "is-checked") == "true" || first_run))
		var/i = 2
		for(var/k in keylist)
			TO_OUTPUT(src, "<a href='?function=varedit;var=[k];ref=\ref[data]'>[k]</a>" , "[window_ref].varsgrid:1,[i]")
			var/value = datum_vars[k]
			if(isnull(value))
				TO_OUTPUT(src, "null", "[window_ref].varsgrid:2,[i++]")
			else if(islist(value))
				var/list/olist = value
				var/list_string = "/list = [olist.len]"
				if(k != "vars" && olist.len < 20) // grid elements wont scroll down a long cell
					for(var/o in olist)
						list_string = "[list_string]\n   - [o]"
				TO_OUTPUT(src, list_string, "[window_ref].varsgrid:2,[i++]")
			else if(istype(value, /atom))
				TO_OUTPUT(src, value, "[window_ref].varsgrid:2,[i++]")
			else if(istype(value, /datum))
				var/datum/d = value
				TO_OUTPUT(src, "[d.type] ([d])", "[window_ref].varsgrid:2,[i++]")
			else if(k == "appearance")
				TO_OUTPUT(src, "/appearance", "[window_ref].varsgrid:2,[i++]")
			else if(k == "blend_mode")
				TO_OUTPUT(src, "mode: [global.blend_mode_flags["[value]"]]", "[window_ref].varsgrid:2,[i++]")
			else if(isnum(value) && k in list("flags", "sight", "appearance_flags"))
				TO_OUTPUT(src, flags_to_bits(value, k), "[window_ref].varsgrid:2,[i++]")
			else
				TO_OUTPUT(src, "[value]", "[window_ref].varsgrid:2,[i++]")
		first_run = FALSE
		sleep(1 SECOND)

	if(!data)
		winset(src, window_ref, "title=\"View Vars: (Deleted)\"")

/proc/flags_to_bits(flags, _var_name)
	var/list/flag_lookup
	switch(_var_name)
		if("sight")
			flag_lookup = global.sight_flags
		if("appearance_flags")
			flag_lookup = global.appearance_flags
		else
			flag_lookup = global.default_flags
	var/flag_list = "bitflags: [flags]"
	var/bit = 1
	for(var/i = 1 to 16)
		if(flags & bit)
			if(flag_lookup)
				flag_list = "[flag_list]\n   [flag_lookup["[bit]"]]"
			else
				flag_list = "[flag_list]\n   [bit]"
		bit = bit<<1
	return flag_list

/client/proc/ToggleVarsRefresh(string as text)
	set hidden = TRUE
	var/datum/data = locate(copytext(string, 6))
	UpdateViewVars(data, string)

/client/proc/CloseVarsWindow(string as text)
	set hidden = TRUE
	winset(src, string, "parent=none")

//Var editing madness below
/client/Topic(href, href_list[],hsrc)
	if(href_list["function"] == "varedit")
		if(CheckAdminPermission(PERMISSIONS_DEBUG))
			modify_var(src, href_list)
	else
		return ..()

/proc/modify_var(client/_client, list/_href_list)
	var/datum/data = locate(_href_list["ref"])
	if(!istype(data))
		return
	var/var_name  = _href_list["var"]
	var/list/datum_vars = data.GetVars()
	var/var_value =  (var_name in datum_vars) && datum_vars[var_name]
	if(var_name in list("type", "parent_type", "vars") || istype(data, /atom) && (var_name in list("locs")))
		to_chat(_client, "Variable \"[var_name]\" is read-only", MSG_LOG_DEBUG)
	else
		data.SetVar(var_name, change_var(_client, var_value, var_name))

//yes, this is a badass recursive-capable var editing proc
/proc/change_var(client/_client, _var_value = null, _var_name = null)
	set background = 1

	var/var_type
	//beware the conditional chain - its in a debug call chain so thats my excuse for using one
	if(isnull(_var_value))
		var_type = "null"
	else if(istext(_var_value))
		var_type = "text"
	else if(_var_name in list("flags", "sight", "appearance_flags"))
		var_type = "bitfield"
	else if(_var_name == "blend_mode")
		var_type = "blend_mode"
	else if(isnum(_var_value))
		var_type = "number"
	else if(ispath(_var_value))
		var_type = "path"
	else if(isfile(_var_value))
		var_type = "file"
	else if(islist(_var_value))
		var_type = "list"
	else if(istype(_var_value, /alist))
		var_type = "alist"
	else if(istype(_var_value, /matrix))
		var_type = "matrix"
	else if(_var_name == "appearance") // appearances are special snowflakes
		var_type = "appearance"
	else if(istype(_var_value, /datum))
		var/choice = alert(_client, "View or edit var?", null, "View", "Edit", "Cancel")
		switch(choice)
			if("View")
				_client.ViewVars(_var_value)
				return _var_value
			if("Edit")
				var_type = "datum"
			if("Cancel")
				return _var_value
	else if(!_var_value)
		//nothing - shouldn't ever get this far
		return null

	var/new_type = input(_client, "Select type", null, var_type) in list("null", "bitfield", "blend_mode", "number", "text", "path", "file", "list", "matrix", "appearance", "datum")
	switch(new_type)
		if("null")
			return null
		if("blend_mode")
			var/choice = input(_client, "Select blend mode to switch to:", "Var Edit") in global.blend_mode_flag_names
			return global.blend_mode_flag_names[choice]
		if("bitfield")
			var/list/flag_lookup
			switch(_var_name)
				if("sight")
					flag_lookup = global.sight_flag_names
				if("appearance_flags")
					flag_lookup = global.appearance_flag_names
				else
					flag_lookup = global.default_flags
			var/choice = input(_client, "Select bitflag to toggle:", "Var Edit") in flag_lookup
			if(_var_value & flag_lookup[choice])
				_var_value &= ~flag_lookup[choice]
			else
				_var_value |= flag_lookup[choice]
			return _var_value
		if("number")
			return input(_client, "Enter number:", "Var Edit", _var_value) as num|null
		if("text")
			return input(_client, "Enter text:", "Var Edit", _var_value) as text|null
		if("path")
			var/new_path = input(_client, "Enter path:", "Var Edit", _var_value) as text|null
			var/path = text2path(new_path)
			if(!path)
				var/selection = alert(_client, "Path doesn't exist, do you want to set it to null?",null,"Yes","No")
				switch(selection)
					if("Yes")
						return null
					if("No")
						return _var_value
			return path
		if("file")
			var/new_path = input(_client, "Enter file path:", "Var Edit", _var_value) as text|null
			var/new_file = file(new_path)
			if(!isfile(new_file))
				var/selection = alert(_client, "Could not find file, do you want to set it to null?",null,"Yes","No")
				switch(selection)
					if("Yes")
						return null
					if("No")
						return _var_value
			return new_file
		if("list", "alist")
			var/list/return_list = list()
			if(islist(_var_value))
				return_list = _var_value
			var/list_entity = input(_client, "Select list entity:", "List Edit") in return_list + list(" + new entry", "    wipe list", "    cancel")
			if(list_entity == " + new entry")
				var/more = "Yes"
				while(more == "Yes")
					var/new_entry = change_var(_client)
					if(!isnull(new_entry) && (_var_name != "contents" || istype(new_entry, /mob) || istype(new_entry, /obj))) // can only put mobs and objects in contents
						return_list.Add(new_entry)
					else
						to_chat(_client, "Only mobs and objects can be added to an atoms contents list.", MSG_LOG_DEBUG)
					more = alert(_client, "Add another entry?", null, "Yes", "No")
			else if(list_entity == "    cancel")
				return return_list
			else if(list_entity == "    wipe list")
				return list()
			else
				var/selection = alert(_client, "How do you want to change this var?",null,"Edit","Remove")
				switch(selection)
					if("Edit")
						var/index = return_list.Find(list_entity)
						var/new_var = change_var(_client, list_entity)
						return_list[index] = new_var
					if("Remove")
						return_list.Remove(list_entity)
			return return_list
		if("matrix")
			to_chat(_client, "Matrix editing not implemented yet.", MSG_LOG_DEBUG)
			return _var_value
		if("appearance")
			to_chat(_client, "Appearance editing not implemented yet.", MSG_LOG_DEBUG)
			return _var_value
		if("datum")
			to_chat(_client, "Datum editing not implemented yet.", MSG_LOG_DEBUG)
			return _var_value
