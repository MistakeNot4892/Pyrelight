var/global/list/repositories = list()

/datum/repository
	var/name
	var/initialised = FALSE
	var/repo_flags

/datum/repository/New()
	repositories += src

/datum/repository/proc/Initialise()
	var/start_time = world.time
	Setup()
	to_log("Initialised [name] in [round((world.time - start_time)/10, 1)] second\s.")
	initialised = TRUE

/datum/repository/proc/Setup()
	return
