/atom
	var/sing/material/material

/atom/proc/SetMaterial(sing/material/_mat)
	if(ispath(_mat, /sing/material))
		_mat = sys_singletons.GetSingleton(_mat)
	else if(!istype(_mat))
		_mat = null
	if(material == _mat)
		return FALSE
	material = _mat
	return TRUE
