var/global/datum/repository/atoms/repo_atoms = new

/datum/repository/atoms
	name = "Atoms"
	init_priority = 2
	var/alist/atoms_to_initialise = alist()

/datum/repository/atoms/proc/Queue(atom/_atom, list/_args)
	if(initialised)
		_atom.Initialise(arglist(_args))
	else
		atoms_to_initialise[_atom] = _args

/datum/repository/atoms/Setup()
	for(var/atom_ref,atom_data in atoms_to_initialise)
		var/atom/atom = atom_ref
		if(length(atom_data))
			atom.Initialise(arglist(atom_data))
		else
			atom.Initialise()
	atoms_to_initialise.Cut()
	return ..()
