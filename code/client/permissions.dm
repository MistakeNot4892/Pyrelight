/client
	var/permissions = PERMISSIONS_DEFAULT // PERMISSIONS_NONE

/client/proc/CheckAdminPermission(_perm)
	return !!(permissions & _perm)
