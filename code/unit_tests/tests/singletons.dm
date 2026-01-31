/sing/unit_test/singleton_validation
	name = "DEFS - Singletons Shall Validate"

/sing/unit_test/singleton_validation/run_test()
	var/list/failures = list()
	for(var/sing/sing as anything in repo_singletons.GetSingletonsOfType(/sing))
		var/list/sing_failures = sing.Validate()
		if(length(sing_failures))
			failures += "[sing.type]: [jointext(sing_failures, " ")]"
	if(length(failures))
		fail_test("[length(failures)] singleton\s failed validation:\n- [jointext(failures, "\n- ")]")
	else
		pass_test("No singletons failed validation.")
	return 1
