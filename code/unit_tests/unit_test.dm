/sing/unit_test
	var/name
	abstract_type = /sing/unit_test

/sing/unit_test/Validate()
	. = ..()
	if(!name)
		. += "No test name set."

/sing/unit_test/proc/run_test()
	return 0

/sing/unit_test/proc/fail_test(_fail_msg)
	to_log("ERROR: [name] - [_fail_msg]")

/sing/unit_test/proc/pass_test(_pass_msg)
	to_log("PASS: [name] - [_pass_msg]")
