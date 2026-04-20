/proc/to_log(_msg, _log_type = MSG_LOG_DEFAULT)
	world.log << output(_msg, _log_type)

/proc/to_world(_msg, _log_type = MSG_LOG_DEFAULT)
	world << output(_msg, _log_type)

/proc/to_chat(datum/_target, _msg, _log_type = MSG_LOG_DEFAULT)
	TO_OUTPUT(_target, _msg, _log_type)
