/world
	fps = 25
	icon_size = 32
	view = 7
	mob = /mob/creature

/world/New()
	..()
	for(var/datum/repository/repo as anything in repositories)
		if(repo.repo_flags & REPO_NO_INIT)
			continue
		repo.Initialise()
