/proc/to_log(_msg, _log_type = MSG_LOG_DEFAULT)
	world.log << _msg

/proc/to_world(_msg, _log_type = MSG_LOG_DEFAULT)
	world << _msg

/proc/to_chat(datum/_target, _msg, _log_type = MSG_LOG_DEFAULT)
	_target << _msg
