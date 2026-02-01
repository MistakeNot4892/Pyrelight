var/global/datum/game_system/atoms/sys_atoms = new

/datum/game_system/atoms
	name = "Atoms"
	init_priority = 2
	var/alist/atoms_to_initialise = alist()

/datum/game_system/atoms/proc/Queue(atom/_atom, list/_args)
	if(initialised)
		_atom.Initialise(arglist(_args))
	else
		atoms_to_initialise[_atom] = _args

/datum/game_system/atoms/Setup()
	for(var/atom_ref,atom_data in atoms_to_initialise)
		var/atom/atom = atom_ref
		if(length(atom_data))
			atom.Initialise(arglist(atom_data))
		else
			atom.Initialise()
	atoms_to_initialise.Cut()
	return ..()
