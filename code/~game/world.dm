#define UNIT_TEST
/world
	fps = 25
	icon_size = 32
	view = 7
	mob = /mob/creature

/world/New()
	..()
	sort_instance_list(global.repositories)
	for(var/datum/repository/repo as anything in global.repositories)
		if(repo.repo_flags & REPO_NO_INIT)
			continue
		repo.Initialise()

#ifdef UNIT_TEST
	start_unit_tests()
#endif