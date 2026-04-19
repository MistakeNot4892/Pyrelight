/proc/to_log(_msg, _log_type)
	world.log << _msg

/proc/to_world(_msg, _log_type)
	world << _msg

/proc/to_chat(datum/_target, _msg, _log_type)
	_target << _msg
