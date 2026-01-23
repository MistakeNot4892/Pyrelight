/world
	fps = 25
	icon_size = 32
	view = 7

/world/New()
	..()
	var/mob/creature/test = new
	for(var/datum/repository/repo as anything in repositories)
		if(repo.repo_flags & REPO_NO_INIT)
			continue
		repo.Initialise()

	to_log("testing creature pronouns")
	to_log(test.GetPronouns()?.name)
	to_log("testing creature bodytype")
	to_log(test.GetBodytype()?.name)

	to_log("testing hair")
	for(var/sing/sprite_accessory/acc in repo_singletons.GetSingletonsOfType(/sing/sprite_accessory/hair))
		to_log("[acc.name]")
