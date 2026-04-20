/client/proc/DevPanel()
	set waitfor = FALSE
	if(CheckAdminPermission(PERMISSIONS_DEBUG) && winget(src, "devwindow", "is-visible") == "false")
		winset(src, "devwindow", "is-visible=true")
	else
		winset(src, "devwindow", "is-visible=false")
