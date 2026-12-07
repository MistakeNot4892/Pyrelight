var/global/datum/game_system/atoms/sys_atoms = new

#define INIT_ATOM(ATOM, ATOM_DATA, RET) if(length(ATOM_DATA)) { RET = ATOM.Initialise(arglist(ATOM_DATA)) } else { RET = ATOM.Initialise() }
#define LATE_INIT_ATOM(ATOM, ATOM_DATA) if(length(ATOM_DATA)) { ATOM.LateInitialise(arglist(ATOM_DATA))   } else { ATOM.LateInitialise()   }

/datum/game_system/atoms
	name = "Atoms"
	init_priority = 2
	var/alist/atoms_to_initialise = alist()

/datum/game_system/atoms/proc/Queue(atom/_atom, list/_args)
	if(initialised)
		var/ret
		INIT_ATOM(_atom, _args, ret)
		if(ret == INIT_DEFER)
			LATE_INIT_ATOM(_atom, _args)
		return
	atoms_to_initialise[_atom] = _args

/datum/game_system/atoms/Initialise()

	. = ..()

	var/alist/atoms_to_late_init = alist()

	to_log("Initialising [length(atoms_to_initialise)] atom\s.")
	var/ret
	for(var/atom_ref,atom_data in atoms_to_initialise)
		var/atom/atom = atom_ref
		INIT_ATOM(atom, atom_data, ret)
		if(ret == INIT_DEFER)
			atoms_to_late_init[atom_ref] = atom_data
	atoms_to_initialise.Cut()

	if(length(atoms_to_late_init))
		to_log("Late initialising [length(atoms_to_late_init)] atom\s.")
		for(var/atom_ref,atom_data in atoms_to_late_init)
			var/atom/atom = atom_ref
			LATE_INIT_ATOM(atom, atom_data)

	return ..()
