// Dummy type used to VV globals.
/sing/global_vars/GetVars()
	return global.vars

/sing/global_vars/SetVar(_var_name, _var_value)
	global.vars[_var_name] = _var_value
